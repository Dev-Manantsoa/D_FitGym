<?php
require 'dashbord.php';
require '../Model/ConfigSports.php';
require '../Model/connection.php';

$success = false;

$formulaire = new ConfigSports($pdo);

if(isset($_POST['btn']))
{
    $formulaire->Add('Coach',$_POST['nom'],$_POST['tel'],$_POST['age'],$_POST['sexe']);
}
if(isset($_GET['idsupprime']))
{
    $idpasser = $_GET['idsupprime'];
    $formulaire->delete('Coach',$idpasser);
    header('Location: PageCoach.php');

}
$coach =  $formulaire->select('Coach')->fetchAll();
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


        <div class="container justify-content-center shadow w-50 align-items-center my-5">
            <div class="row">
                <div class="col-md-8 text-center mt-4">
                    <i class="fa fa-user fa-3x border border-dark rounded-5 p-3" ></i>
                    <h4 class="my-3 fw-bold border-bottom p-2">Coach</h4>
                    <form action="" method="post" class="">
                        <input required type="text" class="form-control-color w-75 px-3 py-4 my-2" placeholder="Nom" name="nom">
                        <input required type="text" class="form-control-color w-75 px-3 py-4 my-2" placeholder="Telephone" name="tel">
                        <input required type="number" class="form-control-color w-75 px-3 py-4 my-2" placeholder="Age" name="age">
                        <select name="sexe" class="form-control w-75 px-3 py-3 my-2 mx-auto">
                            <option value="" disabled selected>Sexe</option>
                            <option value="1">Homme</option>
                            <option value="2">Femme</option>
                        </select>
                        <input type="submit" class="btn btn-danger w-75 my-2" value="Accepter" name="btn">
                        <input type="submit" class="btn btn-outline-dark w-75 mb-3" value="Liste Coach" name="list"  data-bs-toggle="modal" data-bs-target="#list">
                    </form>
                </div>
            <div class="col-md-4" style="background: linear-gradient(rgba(0,0,0,0.6),rgba(0,0,0,0.5)),url('../Assets//Img/téléchargement\ \(8\).jfif') center center no-repeat;background-size: cover;"></div>
                
            </div>
        </div>
</div>

<!-- Modal -->
 

<!-- Modal -->
<div class="modal fade w-100" id="list" tabindex="-1" aria-labelledby="listLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h1 class="modal-title fs-5 fw-bold text-danger" id="exampleModalLabel">Liste des Coach </h1>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <ul>
            <table class="text-center justify-content-center table table-striped table-hover">
                <thead>
                    <tr>
                        <th>Nom</th>
                        <th>Telephone</th>
                        <th>Age</th>
                        <th>Sexe</th>
                        <th></th>
                    </tr>
                </thead>
                <tbody>
                    <?php foreach($coach as $row):  ?>
                    <tr>
                        <?php if($row['Nom'] != 'Sans Coach'): ?>
                            <th><?= 'Coach '.$row['Nom'] ?></th>
                            <th><?= $row['Tel'] ?></th>
                            <th><?= $row['Age'] ?> ans</th>
                            <th><?= $row['Sexe'] ?></th>
                            <th><i class="fa fa-trash" title="Suprimer" style="color: red;"></i></th>
                        <?php endif ?>
                    </tr>
                    <?php endforeach ?>
                </tbody>
            </table>

        </ul>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-danger" data-bs-dismiss="modal">Fermer</button>
      </div>
    </div>
  </div>
</div>


<?php require 'layout/footer.php' ?>