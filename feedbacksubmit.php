<?php
include_once 'database.php';

if(isset($_POST['submit'])){
	$rate = $_POST['rate'];
	$business_rate = $_POST['businessrate'];
	$hear_about = $_POST['hearabout'];
	$looking_today = $_POST['lookingfor'];

	$to = 'feedback@odotz.com';
	$subject = 'Feedback form Details';
	$message = "How would you rate this page? : ".$rate."\n\n"."On a scale of zero to ten, how likely are you to recommend our business to a friend or colleague? :".$business_rate."\n\n"."How did you first hear about us ? :".$hear_about."\n\n"."Were you able to find what you were looking for today ? :".$looking_today."\n\n\n".$msg;
	$headers ="From: ".$email;
	

	if(mail($to, $subject, $message, $headers)){
 		header("Location:feedback.html");
 	}else{
 		echo "Something went wrong !"; 	
 	    
 	}
}

?>
											
