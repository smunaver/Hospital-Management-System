<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
include("newfunc.php");
if(isset($_POST['patient_search_submit']))
{
  $contact=$_POST['patient_contact'];
  $query = "select * from patreg where contact LIKE '%$contact%' OR email LIKE '%$contact%' OR fname LIKE '%$contact%' OR lname LIKE '%$contact%'";
  $result = mysqli_query($con,$query);
  echo '<!DOCTYPE html>
<html>
<head>
  <title>Patient Details</title>
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0-beta/css/bootstrap.min.css" integrity="sha384-/Y6pD6FV/Vv2HJnA6t+vslU6fwYXjCFtcEpHbNJ0lyAFsXTsjBbfaDjzALeQsN6M" crossorigin="anonymous">
</head>
<body>
<div class="container-fluid" style="margin-top:50px;">
  <div class="card">
  <div class="card-body" style="background-color:#342ac1;color:#ffffff;">
<table class="table table-hover">
  <thead>
    <tr>
      <th scope="col">First Name</th>
      <th scope="col">Last Name</th>
      <th scope="col">Email</th>
      <th scope="col">Contact</th>
    </tr>
  </thead>
  <tbody>';
  $found = false;
  while ($row=mysqli_fetch_array($result)){
    $found = true;
    $fname = $row['fname'];
    $lname = $row['lname'];
    $email = $row['email'];
    $contact = $row['contact'];
    echo "<tr>
      <td>$fname</td>
      <td>$lname</td>
      <td>$email</td>
      <td>$contact</td>
    </tr>";
  }
  if (!$found) {
    echo '<tr><td colspan="4"><center>No entries found! Please enter valid details.</center></td></tr>';
  }
  echo '</tbody></table><center><a href="admin-panel1.php#list-doc" class="btn btn-light">Back to Dashboard</a></div></center></div></div></div>';
}
?>
</body>
</html>