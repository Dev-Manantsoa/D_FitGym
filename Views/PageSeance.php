<?php
require 'dashbord.php';
require '../Model/ConfigSports.php';
require '../Model/connection.php';

$formulaire = new ConfigSports($pdo);

if(isset($_POST['Appliquer'])){
    $prix = $_POST['prix'];
    $verifypayer = (int) str_replace([' ','Ar'],'',$prix);
    $query=$pdo->prepare('UPDATE PrixSeance SET  Prix = :Prix WHERE id = 1');
            $query->execute(['Prix'=> $verifypayer]);
            header('Location: PageSeance.php');
}

if(isset($_POST['btn']))
{
    $payer = $_POST['payer'];
    $verifypayer = (int) str_replace([' ','Ar'],'',$payer);
    $tel = $_POST['tel'];
    $formattel = preg_replace('/^(\d{3})(\d{2})(\d{3})(\d{2})$/' , '$1 $2 $3 $4' , $tel);
    $formulaire->Add('Seance',$_POST['nom'],$formattel,$_POST['heure'],$verifypayer,$_POST['date'],$_POST['sexe'],$_POST['idCoach']);
}


$now = date('Y-m-d');
$sql = 'SELECT Seance.id,Seance.NomSeance,Seance.Tel,Seance.Heure,Seance.Payer,Seance.DateSeance,Seance.Sexe
        ,Coach.Nom FROM Seance INNER JOIN Coach ON Seance.idCoach = Coach.id';

if(isset($_GET['idsupprime']))
{
    
    $idpasser = $_GET['idsupprime'];
    $formulaire->delete('Seance',$idpasser);
    header('Location: PageSeance.php');

}

if(!empty($_POST['q'])){
    $search = $_POST['q'];
    $sql .= " WHERE DateSeance = '$search'";
}else
{
   $sql .= " WHERE DateSeance = '$now' ";
}

$limit =6;
$page = (int)($_GET['p'] ?? 1);
$count  = $pdo->query("SELECT COUNT(*) as count FROM Seance WHERE DateSeance = '$now'")->fetch();
$count_inversion = (int)($count['count']);
$offset = ($page -1) * $limit;
$number_page= ceil($count_inversion / $limit);
$tri_Matricule = 'DESC';

$sql .= " ORDER BY Seance.id $tri_Matricule LIMIT $limit OFFSET $offset";
$views = $pdo->query($sql);
$rows = $views->fetchAll();

$select = $formulaire->select('Coach')->fetchAll();
$prixSeance  = $formulaire->select('PrixSeance')->fetch();

?>

<div class="w-100  m-2" >
        <div class="border shadow w-100 rounded d-flex align-items-center justify-content-between" style="height: 70px;">
           <form action="" method="post">
                <div>
                    <input type="date" class="form-control-color mx-3" placeholder="Recherche" name="q" style="width: 220px;">
                    <input type="submit" class="btn btn-outline-dark " value="Recherche" name="search" style="height: 45px;">
                </div>
           </form>
            <div>
                <label><?= $datefr ?></label>
            </div>
            <div class="">
                <label class="fw-bold"><?= $_SESSION['admin'] ?></label>
                <img src="../Assets/Img/img_avatar1.png" class="img rounded-5 mx-3" style="width: 50px; height: 60px;">
            </div>
        </div>

        <div class="container ">
            <div class="row">
                <div class="col-md-8 text-center">
                        <h3 class="w-100 mt-4 p-4 border-danger border-bottom shadow fw-bold text-start rounded-2" style="font-family: 'Trebuchet MS', 'Lucida Sans Unicode', 'Lucida Grande', 'Lucida Sans', Arial, sans-serif;">
                            Clients Aujourd'hui
                        </h3>
                    <table class="table table-stripped text-center border-bouttom border-dark table-hover mt-5">
                        <thead class="fw-bold text-danger">
                            <tr>
                                <th>Nom</th>
                                <th>Sexe</th>
                                <th>Tel</th>
                                <th>Heure</th>
                                <th>Coach</th>
                                <th>Seance</th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach($rows as $row): ?>
                                <tr>
                                    <td><?= $row['NomSeance'] ?></td>
                                    <td><?= $row['Sexe'] ?></td>
                                    <td><?= $row['Tel'] ?></td>
                                    <td><?= $row['Heure'] ?></td>
                                    <td><?= $row['Nom'] ?></td>
                                    <td><?= $row['Payer'].' Ar'; ?></td>
                                    <td class="d-flex">
                                        <a href="?idsupprime=<?= $row['id'] ?>" ><i class="fa fa-trash mx-2" title="Supprimer" style="color: red;"></i></a>
                                    </td>
                                </tr>
                            <?php endforeach ?>
                        </tbody>
                    </table>

                    <?php if(count($rows) < 6 && $page == 1): ?>
                    <?php else: ?>
                        <div class="d-flex text-center mt-4 justify-content-center">
                            <?php if($page == 1): ?>
                                <a href="" class="mx-2 btn btn-secondary disabled" style="width: 100px;" >Precedent</a>
                            <?php else :?>
                                <a href="?p=<?= $page-1?>" class="mx-2 btn btn-secondary" style="width: 100px;">Precedent</a>
                            <?php endif ?>
                            <?php for($i=1 ; $i <= $number_page; $i++): ?>
                                <?php if($i == $page): ?>
                                    <div style="width: 30px;" class="justify-items-center">
                                        <a href="?p=<?= $i ?>" class="page-link border border-primary bg-primary text-white p-1 mx-1"><?= $i ?></a>
                                    </div>
                                <?php else: ?>
                                    <div style="width: 30px;" class="justify-items-center">
                                        <a href="?p=<?= $i ?>" class="page-link border border-primary p-1 mx-1"><?= $i ?></a>
                                    </div>
                                <?php endif ?>
                            <?php endfor ?>
                            <?php if($number_page > 1 && $page < $number_page) : ?>
                                <a href="?p=<?= $page+1?>" class="mx-2 btn btn-secondary " style="width: 100px;" >Next</a>
                            <?php else :?>
                                <a href="" class="mx-2 btn btn-secondary disabled" style="width: 100px;">Next</a>
                            <?php endif ?>
                        </div>
                    <?php endif ?>
            </div>


                <div class="col-md-4 text-center justify-content-center mt-3">
                    <form action="" method="post" class="border shadow rounded p-3 ">
                        <h4 class="fw-bold text-start border-bottom w-75 border-danger " style="font-family: 'Trebuchet MS', 'Lucida Sans Unicode', 'Lucida Grande', 'Lucida Sans', Arial, sans-serif;">
                            Séance FitGym
                        </h4>

                        <input required type="text" class="form-control-color w-100 px-3 py-4 my-2" placeholder="Nom" name="nom">
                        <select name="sexe" class="form-control w-100 px-3 py-3 my-2">
                            <option value="" disabled selected>Sexe</option>
                            <option value="1">Homme</option>
                            <option value="2">Femme</option>
                        </select>
                        <input required type="text" class="form-control-color w-100 px-3 py-4 my-2" placeholder="Telephone" name="tel">
                        <input required type="time" class="form-control-color w-100 px-3 py-4 my-2"  name="heure">
                        <select name="idCoach"  class="form-control mb-2 w-100 px-3 py-3 my-2">
                            <option value="" disabled selected>Choisir votre Coach</option>
                            <?php foreach($select as $row): ?>
                                <?php if($row['Nom'] == 'Sans Coach'): ?>
                                    <option value="<?= $row['id']?>" ><?= $row['Nom'] ?></option>
                                <?php else: ?>
                                    <option value="<?= $row['id']?>" ><?= 'Coach '.$row['Nom']?></option>
                                <?php endif ?>
                            <?php endforeach ?>
                        </select>
                        <input readonly type="text" class="form-control-color w-100 px-3 py-4 my-2" placeholder="Droit de Séance" name="payer" value="<?= $prixSeance['Prix']. ' Ar' ?>">
                        <input readonly id="now" type="date" class="form-control-color w-100 px-3 py-4 my-2" " name="date">
                        
                        <input type="submit" class="btn btn-danger w-100 mt-2" value="Accepter" name="btn">
                        <input type="submit" class="btn btn-outline-dark  w-100 mt-2" value="Prix des Seances" name="btn" data-bs-toggle="modal" data-bs-target="#Seance">
                    </form>
                </div>
            </div>
        </div>  
    </div>


    <!-- Modal -->
    <div class="modal fade w-100" id="Seance" tabindex="-1" aria-labelledby="SeanceLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h1 class="modal-title fs-5 fw-bold text-danger" id="exampleModalLabel">Droit de Seance</h1>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form action="" method="post">
                    <div class="modal-body justify-content-center text-center">
                        <label class="fw-bold">Seance</label><br>
                        <input type="text" value="<?= $prixSeance['Prix']. ' Ar' ?>" class="form-control-color w-100 my-3" readonly>
                        <input type="text"  placeholder="Nouveau Seance (Ar)" class="w-100 form-control-color" required name="prix">
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-danger" data-bs-dismiss="modal">Fermer</button>
                        <input type="submit" class="btn btn-dark" value="Appliquer" name="Appliquer">
                    </div>
                </form>
            </div>
        </div>
    </div>
<script src="../Assets/js/date.js"></script>
<?php require 'layout/footer.php' ?>