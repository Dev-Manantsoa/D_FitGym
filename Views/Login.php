<?php
require '../Model/Auth.php';
$host='mysql:dbname=gsports;host=localhost';
$user='root';
$password='';

session_start();
$error =false;
$message= null;

if(!empty($_SESSION['id']))
{
    header('Location: index.php');
    exit();
}

if(!empty($_POST))
{   
    $pdo = new PDO($host, $user, $password,[
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_OBJ,
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION
    ]);
    $auth = new Auth($pdo);
    $user = $auth->login($_POST['pseudo'],$_POST['password']);
    if($user)
    {
        header('Location: index.php');
        exit();
    }
    $error = true;
    $message = "Indetifiants invalide !!!";
}


?>

 
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="../Assets/boostrap/css/bootstrap.min.css">
    <link rel="stylesheet" href="../Assets/Css/style.css">
    <title>Document</title>
</head>
<body style="background-color: black;">
    <div class="container justify-content-center align-items-center d-flex" style="height: 90vh;">
        <form action="" method="post" class="text text-center border shadow p-5 w-50 mx-auto form-group" style="background-color: white;">
            <h4 class="text text-dark fw-bolder">FitGym</h4>
            <input type="text" class="form-control-color w-100 my-2 <?php if($error): ?>
                <?= 'is-invalid' ?>
                <?php else: ?>
                <?= 'is-valid' ?>
                <?php endif ?>  ?>'" placeholder="Pseudo" name="pseudo" required>
            <input type="password" class="form-control-color w-100 my-2 <?php if($error): ?>
                <?= 'is-invalid' ?>
                <?php else: ?>
                <?= 'is-valid' ?>
                <?php endif ?>  ?>'" placeholder="Mot de passe" name="password" required> 
            <?php if($error): ?>
                <div class="invalid-feedback text-center fw-bold"><?= $message ?></div>
            <?php endif ?>
            <input type="submit" class="btn btn-outline-dark w-100 my-3 fw-bold  fw-bolder" value="Connecter">
            <a href="#" class="text text-body-tertiary text-decoration-none">Mot de passe oublié ?</a>
        </form>
    </div>
    <script src="../Assets/boostrap/js/bootstrap.bundle.min.js"></script>
</body>
</html>
