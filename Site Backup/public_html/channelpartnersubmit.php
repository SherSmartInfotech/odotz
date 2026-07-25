<?php
include_once 'database.php';

if(isset($_POST['submit'])){
	$firstname = $_POST['first_name'];
	$emailaddress = $_POST['email_address'];
	$lastname = $_POST['last_name'];
	$confirmemail = $_POST['confirm_email_address'];
	$phonenumber = $_POST['phone_number'];
	$preferredlocation = $_POST['preferred_location'];
	$retailarea = $_POST['retail_area'];
	$city = $_POST['city'];
	$state = $_POST['state'];
	$postalcode = $_POST['postal_code'];
	$message = $_POST['message'];

	$to = 'partners@odotz.com';
	$subject = 'Partner Form Detail';
	$message = "First Name: ".$firstname."\n"."Last Name: ".$lastname."\n"."Email :".$emailaddress."\n"."Phone Number :".$phonenumber."\n"."Preferred Location :".$preferredlocation."\n"."Retail Area :".$retailarea."\n"."City :".$city."\n"."State :".$state."\n"."Postal Code :".$postalcode."\n\n\n".$message;
	$headers ="From: ".$email;
	

	if(mail($to, $subject, $message, $headers)){
 		header("Location:channelpartner.html");
 	}else{
 		echo "Something went wrong !"; 	
 	    
 	}
}

?>
											
