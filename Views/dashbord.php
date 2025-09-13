<?php
require 'layout/header.php';
require '../Model/Function.php';
session_start();
if(!isset($_SESSION['id']))
{
    header('Location: Login.php');
    exit();
}


$datenow = new DateTime(date('l d M Y'));
$formatter = new IntlDateFormatter(
    'fr_FR', // locale française
    IntlDateFormatter::FULL, // format long (ex: dimanche 13 avril 2025)
    IntlDateFormatter::NONE,
    'Europe/Paris',
    IntlDateFormatter::GREGORIAN
);
$datefr = $formatter->format($datenow);

?>
<div class="sidebar">
        <div class="logo">FitGym</div>
        <ul class="menu">
            <?= Title('index.php','fa-tachometer-alt', 'Dashboard') ?>
            <?= Title('PageMembre.php','fa-users', 'Membre') ?>
            <?= Title('PageCoach.php','fa-user-plus', 'Coach') ?>                         
            <?= Title('PageSeance.php','fa-dumbbell', 'Séance') ?>
            <?= Title('PageAbonnement.php','fa-id-card', 'Abonnement') ?>    
            <?= Title('PageSuivi.php','fa-user-check', 'Suivis') ?>                         
            <li class="logout">
                <a href="../Model/logout.php">
                    <i class="fas fa-sign-out-alt"></i>
                            <span>Logout</span>
                </a>
            </li>
        </ul>
</div>




    
    





