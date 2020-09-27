<?php

 $con = mysqli_connect('localhost','root','','tut');
 $json = file_get_contents('php://input');

 $obj = json_decode($json,true);

 $email = $obj['email'];
 $password = $obj['password'];
 
 $query = "select * from users where email = '$email' and password = '$password' ";
 
 $check = mysqli_fetch_array(mysqli_query($con,$query));
 
	if(isset($check)){
		 $Success = 'Success';
		 $SuccessMSG = json_encode($Success);
		 echo $SuccessMSG ; 
	 }
	 
	 else{
		$Invalid = 'Wrong Username or Password' ;
		$InvalidJSon = json_encode($Invalid);
		 echo $InvalidJSon ;
	 }
 
 mysqli_close($con);
?>
