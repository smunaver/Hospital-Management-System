<?php
/**
 * Inspireit IT Solutions HMS - Database Configuration
 * Centralized database credentials for all modules.
 */

define('DB_HOST', 'mysql');
define('DB_USER', 'hms_user');
define('DB_PASS', 'hms_password');
define('DB_NAME', 'myhmsdb');

$con = mysqli_connect(DB_HOST, DB_USER, DB_PASS, DB_NAME);

if (!$con) {
    die("Database connection failed: " . mysqli_connect_error());
}
?>
