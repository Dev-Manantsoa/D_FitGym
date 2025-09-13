<?php
require 'dashbord.php';
require '../Model/ConfigSports.php';
require '../Model/connection.php';

$formulaire = new ConfigSports($pdo);
$membre = $formulaire->select('Membre')->fetchAll();
$abonnement = $formulaire->select('Abonnement')->fetchAll();
$error = null;

if(isset($_POST['btn']))
{
    $membreabonner =  $_POST['idM'];
    $dateverify = $_POST['debutA'];
    $condition = " WHERE idM = $membreabonner";
    $verify = $formulaire->select('ClientAbonnement',$condition)->fetch();
    if($verify != null)
    {
        if($verify['DebutDate'] < $dateverify &&  $dateverify < $verify['DebutFin'])
        {
            $error = 'Abonnement en cours';
        }
    }else
    {
        $payer = $_POST['payer'];
        $nombre = (int)filter_var(str_replace(' ','',$payer),FILTER_SANITIZE_NUMBER_INT);
        $formulaire->Add('Clientabonnement',$membreabonner,$_POST['idA'],$dateverify,$_POST['finitA'],$nombre,$_POST['date']);
        
    }
}



?>



<div class="w-100  m-2" >
        <div class="border shadow w-100 rounded d-flex align-items-center justify-content-between" style="height: 70px;">
            <div>
                <input type="search" class="form-control-color mx-3" placeholder="Recherche" style="width: 220px;">
                <input type="submit" class="btn btn-outline-dark " value="Recherche" style="height: 45px;">
            </div>
            <div>
                <label><?= $datefr ?></label>
            </div>
            <div class="">
                <label class="fw-bold"><?= $_SESSION['admin'] ?></label>
                <img src="../Assets/Img/img_avatar1.png" class="img rounded-5 mx-3" style="width: 50px; height: 60px;">
            </div>
        </div>

        <?php if($error): ?>
            <script>alert('<?= $error ?>')</script>
        <?php endif ?>

        <div class="container shadow  my-5">
            <div class="row ">
                <div class="col-md-6 p-4" >
                    <h3 class="mb-3 fw-bold text-start border-bottom w-50 border-danger " style="font-family: 'Trebuchet MS', 'Lucida Sans Unicode', 'Lucida Grande', 'Lucida Sans', Arial, sans-serif;">
                        Abonnement FitGym
                    </h3>
                    <form action="" method="POST">
                    <input readonly id="now" type="date" class="form-control-color w-50 px-3 py-4 my-2" placeholder="Nom Membre" name="date">
                        <select name="idM"  class="form-control mb-2 w-100 px-3 py-3 my-2">
                            <option value="" disabled selected>Choisir le membre</option>
                            <?php foreach($membre as $row): ?>
                                <option value="<?= $row['id']?>" ><?= $row['Nom'].' '.$row['Prenom'].' - '.$row['Age'].' ans' ?></option>
                            <?php endforeach ?>
                        </select>

                        <select name="idA"   id="increment" class="form-control mb-2 w-100 px-3 py-3 my-2">
                            <option value="" disabled selected>Choisir le type d'abonnement</option>
                            <?php foreach($abonnement as $row): ?>
                                <option value="<?= $row['id'] ?>"><?= $row['TypeAbonnement'].' - '.$row['Duration'] ?></option>
                            <?php endforeach ?>
                        </select>
                        
                        <div class="row my-2">
                            <div class="col-md-6">
                                <p>Debute le: </p><input required id="date1" type="date" class="form-control-color  w-100 px-3 py-4 " placeholder="Nom" name="debutA">
                            </div>
                            <div class="col-md-6">
                                <p>Finit le: </p><input required id="date2" type="date" class="form-control-color w-100 px-3 py-4" placeholder="Nom" name="finitA" readonly>
                            </div>
                        </div>
                        <input required id="montant" type="text" class="form-control-color w-100 px-3 py-4 my-2" placeholder="Montant total" name="payer" readonly>
                        <input type="submit" class="btn btn-danger w-100 mt-2" value="Accepter" name="btn">
                        <a href="?gestionAbonnement=true" class="btn btn-outline-dark w-100 mt-2">Gestion des Abonnements</a>
                    </form>
                </div>
                <div class="col-md-6 text-center justify-content-center d-flex align-items-center" style="background: linear-gradient(rgba(0,0,0,0.6),rgba(0,0,0,0.5)),url('../Assets//Img/téléchargement.jfif') center center no-repeat; background-size: cover;height: auto;">
                    <div class=" text-light fw-bold border-bottom border-danger" style="font-size: 80px;font-family: 'Trebuchet MS', 'Lucida Sans Unicode', 'Lucida Grande', 'Lucida Sans', Arial, sans-serif;">Fit<label class="text-danger">Gym</label></div>
                </div>
            </div>
        </div>
    </div>


<script src="../Assets/js/date.js"></script>
<script src="../Assets/js/conig.js"></script>
<?php require 'layout/footer.php' ?>