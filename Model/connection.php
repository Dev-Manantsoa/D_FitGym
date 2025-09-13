<?php
$host='mysql:dbname=gsports;host=localhost';
$user='root';
$password='';

$pdo = new PDO($host, $user, $password,[
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION
]);


