<?php session_start();
$_POST = $_SESSION['post'];
if ($_POST) {
$message = "Nimi: " . $_POST['nimi'] . "<br>\n";
$message .= "Osoite: ".$_POST['osoite'] . "<br>\n";
$message .= "Puhelinnumero: ".$_POST['puhnro'] . "<br>\n";
if ($_POST['kaynti'] == "on") {
 $message .= "Haluan ilmaisen arviok&auml;ynnin: " . $_POST['pvm'] . ", klo ". $_POST['klo'] . "\n<br>";
}
$message .=  $_POST['calcresults'];

$from_name  = "Palkkiolaskuri.com";
$from = "palkkio@palkkiolaskuri.com";

//$email_name = "Jarno Eerola";
//$email = "jarno-@city.fi";
$email_name = "Timo Pitkänen";
$email = "tpitkane@gmail.com";
$headers = "To: ".$email_name."<".$email.">" . "\r\n";
$headers .= "From: ".$from_name." <".$from.">" . "\r\n";
$headers .= "Date: ".date("r") . "\r\n";
$headers .= "MIME-Version: 1.0" . "\r\n";
$headers .= "Content-type: text/html; charset=utf-8" . "\r\n";
$headers .= "Message-Id: <".md5(uniqid(microtime()))."@".$_SERVER["SERVER_NAME"].">\r\n";
$subject = utf8_decode("Lomaketietojen lähetys");
mail($email, $subject, $message, $headers);
header("location: formsent.php");
}?>