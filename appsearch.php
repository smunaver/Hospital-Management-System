<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
include("newfunc.php");
if(isset($_POST['app_search_submit']))
{
  $contact=$_POST['app_contact'];
  $query = "select * from appointmenttb where contact LIKE '%$contact%' OR fname LIKE '%$contact%' OR lname LIKE '%$contact%' OR doctor LIKE '%$contact%'";
  $result = mysqli_query($con,$query);
  echo '<!DOCTYPE html>
<html>
<head>
  <title>Appointment Details</title>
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
      <th scope="col">First Name</th>
      <th scope="col">Last Name</th>
      <th scope="col">Email</th>
      <th scope="col">Contact</th>
      <th scope="col">Doctor Name</th>
      <th scope="col">Fees</th>
      <th scope="col">Date</th>
      <th scope="col">Time</th>
      <th scope="col">Status</th>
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
    $doctor = $row['doctor'];
    $docFees= $row['docFees'];
    $appdate= $row['appdate'];
    $apptime = $row['apptime'];
    if(($row['userStatus']==1) && ($row['doctorStatus']==1))
      $appstatus = "Active";
    elseif(($row['userStatus']==0) && ($row['doctorStatus']==1))
      $appstatus = "Cancelled by Patient";
    elseif(($row['userStatus']==1) && ($row['doctorStatus']==0))
      $appstatus = "Cancelled by Doctor";
    else
      $appstatus = "Cancelled";
    echo "<tr>
      <td>$fname</td>
      <td>$lname</td>
      <td>$email</td>
      <td>$contact</td>
      <td>$doctor</td>
      <td>$docFees</td>
      <td>$appdate</td>
      <td>$apptime</td>
      <td>$appstatus</td>
    </tr>";
  }
  if (!$found) {
    echo '<tr><td colspan="9"><center>No entries found! Please enter valid details.</center></td></tr>';
  }
  echo '</tbody></table><center><a href="admin-panel1.php" class="btn btn-light">Back to Dashboard</a></div></center></div></div></div>';
}
?>
</body>
</html>