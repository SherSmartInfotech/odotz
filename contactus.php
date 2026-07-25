<?php
include_once 'database.php';

if(isset($_POST['submit'])){
	$name = $_POST['name'];
	$email = $_POST['email'];
	$confirmemail = $_POST['cemail'];
	$phoneno = $_POST['phonenumber'];
	$msg = $_POST['message'];

	$to = 'info@odotz.com';
	$subject = 'Contact Us Details';
	$message = "Name: ".$name."\n"."Email :".$email."\n"."Phone Number :".$phoneno."\n\n".$msg;
	$headers ="From: ".$email;
	

	if(mail($to, $subject, $message, $headers)){
 		header("Location:contact.html");
 	}else{
 		echo "Something went wrong !"; 	
 	    
 	}
}

?>
											
