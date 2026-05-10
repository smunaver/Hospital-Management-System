# HMS — Jenkins Deployment Plan

## Server Readiness

| Component | Status | Notes |
|---|---|---|
| **Jenkins** | ✅ Running v2.563 | Plugins: Git, Pipeline, Credentials, SSH — all present |
| **PHP** | ❌ Not installed | Need php8.2 + mysqli, gd, mbstring, xml, curl |
| **MySQL** | ❌ Not installed | Neither MySQL nor MariaDB |
| **Web Server** | ❌ Not installed | No Apache or Nginx |
| **`/var/www/html/`** | ❌ Does not exist | Web root needs to be created |
| **`www-data` user** | ✅ Exists | Ready for Apache |
| **sudo for jenkins** | ❌ Not configured | Need NOPASSWD for mysql/systemctl/rsync |
| **Jenkins jobs** | ❌ None created | Need HMS pipeline job |

---

## Step 1 — Install LAMP Stack

```bash
sudo apt update
sudo apt install -y apache2 mysql-server php8.3 \
  php8.3-mysqli php8.3-gd php8.3-mbstring php8.3-xml php8.3-curl

sudo systemctl enable --now apache2
sudo systemctl enable --now mysql
```

## Step 2 — Secure MySQL & Import Database

```bash
sudo mysql_secure_installation
sudo mysql -e "CREATE DATABASE IF NOT EXISTS myhmsdb;"
sudo mysql -e "CREATE USER IF NOT EXISTS 'hms_user'@'localhost' IDENTIFIED BY 'hms_password';"
sudo mysql -e "GRANT ALL PRIVILEGES ON myhmsdb.* TO 'hms_user'@'localhost';"
sudo mysql -e "FLUSH PRIVILEGES;"
sudo mysql myhmsdb < /path/to/myhmsdb.sql
```

## Step 3 — Grant Jenkins sudo Access

```bash
echo "jenkins ALL=(ALL) NOPASSWD: /usr/bin/rsync, /usr/bin/systemctl, /usr/bin/mysql, /usr/sbin/a2ensite, /usr/sbin/a2dissite" | sudo tee /etc/sudoers.d/jenkins
```

## Step 4 — Add Jenkins Credential

In Jenkins web UI (`http://<server>:8080`):

1. **Manage Jenkins > Credentials > System > Global credentials > Add Credentials**
2. **Kind:** `Username with password`
3. **ID:** `hms-db-password`
4. **Username:** `hms_user`
5. **Password:** `hms_password`

## Step 5 — Create Jenkinsfile

Place the following in the repo root as `Jenkinsfile`:

```groovy
pipeline {
    agent any

    environment {
        DB_HOST = 'localhost'
        DB_USER = 'hms_user'
        DB_PASS = credentials('hms-db-password')
        DB_NAME = 'myhmsdb'
        WEB_ROOT = '/var/www/html/hms'
    }

    stages {
        stage('Checkout') {
            steps { git branch: 'main', url: 'https://your-repo-url.git' }
        }
        stage('PHP Syntax Check') {
            steps { sh 'find . -name "*.php" -exec php -l {} \\;' }
        }
        stage('Setup MySQL') {
            steps {
                sh """
                    sudo mysql -e "CREATE DATABASE IF NOT EXISTS ${DB_NAME};"
                    sudo mysql -e "CREATE USER IF NOT EXISTS '${DB_USER}'@'localhost' IDENTIFIED BY '${DB_PASS}';"
                    sudo mysql -e "GRANT ALL ON ${DB_NAME}.* TO '${DB_USER}'@'localhost';"
                    sudo mysql -e "FLUSH PRIVILEGES;"
                    sudo mysql ${DB_NAME} < myhmsdb.sql
                """
            }
        }
        stage('Configure App') {
            steps {
                writeFile file: 'config.php', text: """<?php
define('DB_HOST', '${DB_HOST}');
define('DB_USER', '${DB_USER}');
define('DB_PASS', '${DB_PASS}');
define('DB_NAME', '${DB_NAME}');
\$con = mysqli_connect(DB_HOST, DB_USER, DB_PASS, DB_NAME);
if (!\$con) { die("DB failed: " . mysqli_connect_error()); }
?>"""
                sh """
                    sed -i "s|define('DB_SERVER','localhost');|define('DB_SERVER','${DB_HOST}');|" include/config.php
                    sed -i "s|define('DB_USER','root');|define('DB_USER','${DB_USER}');|" include/config.php
                    sed -i "s|define('DB_PASS' ,'');|define('DB_PASS' ,'${DB_PASS}');|" include/config.php
                    sed -i "s|define('DB_NAME', 'hms');|define('DB_NAME', '${DB_NAME}');|" include/config.php
                """
            }
        }
        stage('Deploy') {
            steps {
                sh """
                    sudo mkdir -p ${WEB_ROOT}
                    sudo rsync -av --delete --exclude='.git' --exclude='Jenkinsfile' --exclude='docker-compose.yml' --exclude='README.md' ./ ${WEB_ROOT}/
                    sudo chown -R www-data:www-data ${WEB_ROOT}
                """
            }
        }
        stage('Restart Apache') {
            steps { sh 'sudo systemctl restart apache2' }
        }
    }
}
```

## Step 6 — Create Jenkins Pipeline Job

In Jenkins web UI:

1. **New Item** → Name: `hms-deploy` → Type: **Pipeline**
2. Under **Pipeline**:
   - Definition: `Pipeline script from SCM`
   - SCM: `Git`
   - Repo URL: your Git repo URL
   - Script Path: `Jenkinsfile`

## Step 7 — Run Pipeline

Click **Build Now** on the `hms-deploy` job. Access the app at:

```
http://<server-ip>/hms
```

---

## Post-Deployment Default Credentials

| Role | Login | Password |
|---|---|---|
| Admin | `admin` | `admin123` |
| Doctor | `ashok` | Set via admin panel |
| Patient | Any registered email | Set during registration |

## Caveats

- PHP 8.3 is used (Ubuntu 24.04); minimum PHP 7.2 required (for `password_hash`/`password_verify`)
- The codebase uses raw string interpolation in SQL queries (no prepared statements) — no CSRF protection either
- No test suite exists — pipeline only gates on `php -l` syntax check
- The MySQL password is passed via Jenkins Credentials binding; `config.php` will contain it in plaintext on disk post-deployment
