<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
include("newfunc.php");
if(isset($_POST['mes_search_submit']))
{
  $contact=$_POST['mes_contact'];
  $query = "select * from contact where contact LIKE '%$contact%' OR name LIKE '%$contact%' OR email LIKE '%$contact%'";
  $result = mysqli_query($con,$query);
  echo '<!DOCTYPE html>
<html>
<head>
  <title>User Messages</title>
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0-beta/css/bootstrap.min.css" integrity="sha384-/Y6pD6FV/Vv2HJnA6t+vslU6fwYXjCFtcEpHbNJ0lyAFsXTsjBbfaDjzALeQsN6M" crossorigin="anonymous">
</head>
<body>
<div class="container-fluid" style="margin-top:50px;">
  <div class="card">
  <div class="card-body" style="background-color:#342ac1;color:#ffffff;">
<table class="table table-hover">
  <thead>
    <tr>
      <th scope="col">User Name</th>
      <th scope="col">Email</th>
      <th scope="col">Contact</th>
      <th scope="col">Message</th>
    </tr>
  </thead>
  <tbody>';
  $found = false;
  while ($row=mysqli_fetch_array($result)){
    $found = true;
    $name = $row['name'];
    $email = $row['email'];
    $contact = $row['contact'];
    $message = $row['message'];
    echo "<tr>
      <td>$name</td>
      <td>$email</td>
      <td>$contact</td>
      <td>$message</td>
    </tr>";
  }
  if (!$found) {
    echo '<tr><td colspan="4"><center>No entries found! Please enter valid details.</center></td></tr>';
  }
  echo '</tbody></table><center><a href="admin-panel1.php" class="btn btn-light">Back to Dashboard</a></div></center></div></div></div>';
}
?>
</body>
</html>