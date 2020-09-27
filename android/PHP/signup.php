<?php


$con = mysqli_connect('localhost','root','','tut');

$json = file_get_contents('php://input');
$obj = json_decode($json,true);

$name = $obj['name'];
$email = $obj['email'];
$password = $obj['password'];

$chk = "select * from users where email='$email'";

$check = mysqli_fetch_array(mysqli_query($con,$chk));
if(isset($check)){

	 $exist = 'Email Already Exist !';
	$existJSON = json_encode($exist);
	 echo $existJSON ; 

  }
 else{

	 $Sql_Query = "insert into users (name,email,password) values ('$name','$email','$password')";
	 if(mysqli_query($con,$Sql_Query)){
		
		$MSG = 'User Signup Successfully' ; 
		$json = json_encode($MSG); 
		 echo $json ;

	 }
	 else{
		echo 'Try Again';
	 }
 }
 mysqli_close($con);
?>