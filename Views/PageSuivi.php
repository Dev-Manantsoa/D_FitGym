<?php
require 'dashbord.php';
require '../Model/ConfigSports.php';
require '../Model/connection.php';

$now = date('Y-m-d');
$sql= "SELECT  membre.nom ,membre.prenom ,membre.adresse,membre.tel,abonnement.typeAbonnement ,clientabonnement.debutdate , clientabonnement.debutfin from clientabonnement INNER JOIN membre ON clientabonnement.idM = membre.id INNER JOIN abonnement ON clientabonnement.idAbonnement = abonnement.id ";

$q1 = $_POST['q1'] ?? `$now`;
$q2 = $_POST['q2'] ?? `$now`;
$string = 'Abonnement';
if(!empty($q1 && $q2))
{  
    $sql .= " WHERE debutdate BETWEEN '$q1' AND '$q2'";
}else if(isset($_GET['attente']))
{
    $sql .=" WHERE debutdate > '$now'";
    $string = 'Abonnement en Attente';

}else if(isset($_GET['encours']))
{
    $sql .= " WHERE debutdate <= '$now' AND debutfin >= '$now'";
    $string = 'Abonnement en cours';

}else
{
    $sql .= " WHERE debutdate <= '$now' AND debutfin >= '$now'";
    $string = 'Abonnement en cours';
}


$countattente = $pdo->query("SELECT COUNT(*) as count FROM Clientabonnement WHERE debutdate > '$now' ")->fetch();
$limit =6;
$page = (int)($_GET['p'] ?? 1);
$count  = $pdo->query("SELECT COUNT(*) as count FROM Seance WHERE DateSeance = '$now'")->fetch();
$count_inversion = (int)($count['count']);
$offset = ($page -1) * $limit;
$number_page= ceil($count_inversion / $limit);
$tri_Matricule = 'ASC';

$sql .= " ORDER BY clientabonnement.debutdate $tri_Matricule LIMIT $limit OFFSET $offset";
$views = $pdo->query($sql);
$rows = $views->fetchAll();

$condition = " SELECT membre.nom ,membre.prenom,membre.tel,clientabonnement.debutfin from clientabonnement INNER JOIN membre ON clientabonnement.idM = membre.id WHERE debutfin = '$now'";
$clientepuiser = $pdo->query($condition)->fetchAll();
?>



<div class="w-100  m-2" >
        <div class="border shadow w-100 rounded d-flex align-items-center justify-content-between" style="height: 70px;">
            <form action="" method="post">
                <div>
                    <input type="date" name="q1" class="form-control-color mx-3" placeholder="Recherche" style="width: 220px;">
                    <input type="date" name="q2" class="form-control-color mx-3" placeholder="Recherche" style="width: 220px;">
                    <input type="submit" name="search" class="btn btn-outline-dark " value="Recherche" style="height: 45px;">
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


        <div class="container-fluid">
            <div class="row">
                <div class="col-md-8" >
                    <h3 class="w-100 mt-4 p-4 border-danger shadow border-bottom fw-bold text-start rounded-2" style="font-family: 'Trebuchet MS', 'Lucida Sans Unicode', 'Lucida Grande', 'Lucida Sans', Arial, sans-serif;">
                            <?= $string ?>
                        </h3>
                    <div class="d-flex justify-content-end mt-3">
                        <a href="?encours=true" class="btn btn-dark mx-2 w-25">En cours</a>
                        <a href="?attente=true" class="btn btn-primary mx-2 w-25 position-relative">En attente
                        <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
                            <?= $countattente['count'] ?>
                        </span>
                        </a>
                    </div>
                    <table class="table table-stripped text-center border-bouttom border-dark table-hover mt-5">
                            <thead class="fw-bold text-danger">
                                <tr>
                                    <th>Nom</th>
                                    <th>Adresse</th>
                                    <th>Tel</th>
                                    <th>Abonnement</th>
                                    <th>Debut le</th>
                                    <th>Jour Restant</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach($rows as $row): ?>
                                    <tr>
                                        <td><?= $row['nom'].' '.$row['prenom'] ?></td>
                                        <td><?= $row['adresse'] ?></td>
                                        <td><?= $row['tel'] ?></td>
                                        <td><?= $row['typeAbonnement'] ?></td>
                                        <td><?= $row['debutdate'] ?></td>
                                        <?php 
                                        $date1 = new DateTime($now);
                                        $date2 = new DateTime($row['debutfin']);
                                        $intervall = $date1->diff($date2);
                                        if($intervall->days <= 30){
                                            $value = $intervall->days;
                                        }else{
                                            $value = $intervall->m .' mois et '.$intervall->d;
                                        }
                                        ?>
                                        <td><strong class="text-danger"><?= $value ?> jours</strong></td>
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

                <div class="col-md-4 my-4 shadow rounded-2 p-4" style="height: 83vh;">
                    <h4 class="fw-bold border-bottom w-75 border-danger text-center mx-auto p-2" style="font-family: 'Trebuchet MS', 'Lucida Sans Unicode', 'Lucida Grande', 'Lucida Sans', Arial, sans-serif;">
                        Notification
                    </h4>
                    <div class="d-flex p-2 my-3">
                        <?php if($clientepuiser == null): ?>
                            <div class="mx-auto mx-3 text-body-tertiary">
                                Aucun notification pour le moment 
                            </div>
                        <?php else: ?>
                            <?php foreach($clientepuiser as $row): ?>
                                <img src="../Assets/Img/images (2).jfif" class="rounded-4" style="height: 120px;width: 100px;">
                                <p class="mx-3 py-2 align-content-center">
                                    Vous devez informé le membre <strong><?= $row['nom'].' '.$row['prenom']  ?></strong> que son abonnement est épuisé aujourdh'hui <br>
                                    <strong>Tel :</strong> <?= $row['tel'] ?>
                                </p>
                            <?php endforeach ?>
                        <?php endif ?>
                    </div>
                </div>
            </div>
        </div>      
</div>
<?php require 'layout/footer.php' ?>