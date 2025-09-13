<?php
require '../Model/ConfigSports.php';
require '../Model/connection.php';
require '../vendor/autoload.php'; 

$formulaire = new ConfigSports($pdo);
$badge = $formulaire->select('Membre',' WHERE id = '.$_GET['badge']);


use Dompdf\Dompdf;
use Dompdf\Options;

ob_start();
require 'Badge.php';
$html = ob_get_clean();
ob_end_clean();


$options = new Options();
$options->set('isHtml5ParserEnabled', true);
$options->set('isPhpEnabled', true);
$dompdf = new Dompdf($options);

$dompdf->loadHtml($html);
$dompdf->setPaper('A6', 'landscape');
$dompdf->render();
$dompdf->stream("badge_membre.pdf", array("Attachment" => 0)); 
?>
