<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
include("newfunc.php");
if(isset($_POST['doctor_search_submit']))
{
  $contact=$_POST['doctor_contact'];
  $query = "select * from doctb where email LIKE '%$contact%' OR username LIKE '%$contact%'";
  $result = mysqli_query($con,$query);
  echo '<!DOCTYPE html>
<html>
<head>
  <title>Doctor Details</title>
  <link rel="shortcut icon" type="image/x-icon" href="images/favicon.png" />
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0-beta/css/bootstrap.min.css" integrity="sha384-/Y6pD6FV/Vv2HJnA6t+vslU6fwYXjCFtcEpHbNJ0lyAFsXTsjBbfaDjzALeQsN6M" crossorigin="anonymous">
</head>
<body>
<div class="container-fluid" style="margin-top:50px;">
  <div class="card">
  <div class="card-body" style="background-color:#342ac1;color:#ffffff;">
<table class="table table-hover">
  <thead>
    <tr>
      <th scope="col">Username</th>
      <th scope="col">Email</th>
      <th scope="col">Specialization</th>
      <th scope="col">Consultancy Fees</th>
    </tr>
  </thead>
  <tbody>';
  $found = false;
  while ($row=mysqli_fetch_array($result)){
    $found = true;
    $username = $row['username'];
    $email = $row['email'];
    $spec = $row['spec'];
    $docFees = $row['docFees'];
    echo "<tr>
      <td>$username</td>
      <td>$email</td>
      <td>$spec</td>
      <td>$docFees</td>
    </tr>";
  }
  if (!$found) {
    echo '<tr><td colspan="4"><center>No entries found! Please enter valid details.</center></td></tr>';
  }
  echo '</tbody></table><center><a href="admin-panel1.php#list-doc" class="btn btn-light">Back to Doctors Section</a></div></center></div></div></div>';
}
?>
</body>
</html>