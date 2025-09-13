<?php
require 'dashbord.php';
require '../Model/ConfigSports.php';
require '../Model/connection.php';


$formulaire = new ConfigSports($pdo);
$membreSelect['id'] = '';
$sql = 'SELECT *FROM Membre';
;if(isset($_POST['Ajouter']))
{
    $tel = $_POST['tel'];
    $formattel = preg_replace('/^(\d{3})(\d{2})(\d{3})(\d{2})$/' , '$1 $2 $3 $4' , $tel);
    $formulaire->Add('Membre',$_POST['nom'],$_POST['prenom'],$_POST['age'],$_POST['adr'],$_POST['sexe'],$formattel,$_POST['date']);
    
}

if(isset($_GET['modif'])) {
    $prepare = $pdo->prepare('SELECT *FROM Membre WHERE id = :id');
    $value = $prepare->execute([
        'id'=> $_GET['modif']
    ]);
    $membreSelect = $prepare->fetch();
}

;if(isset($_POST['Modifier']))
{
    $tel = $_POST['tel'];
    $formattel = preg_replace('/^(\d{3})(\d{2})(\d{3})(\d{2})$/' , '$1 $2 $3 $4' , $tel);
    $query=$pdo->prepare('UPDATE Membre SET  Nom = :Nom ,Prenom = :Prenom ,Age = :Age ,Adresse = :adr ,Tel = :tel WHERE id = :id');
            $query->execute([
                'Nom'=> $_POST['nom'],
                'Prenom'=> $_POST['prenom'],
                'Age'=> $_POST['age'],
                'adr'=> $_POST['adr'] ,
                'tel'=> $formattel,
                'id'=> $_GET['modif']
            ]);
            header('Location: PageMembre.php');
}


if(isset($_GET['idsupprime']))
{
    $idpasser = $_GET['idsupprime'];
    $formulaire->delete('Membre',$idpasser);
    header('Location: PageMembre.php');

}


if(!empty($_POST['q'])){
    $search = $_POST['q'];
    $sql .= " WHERE Nom LIKE '%$search%' OR Prenom LIKE '%$search%' ";
}

    
    $limit = 10;
    $page = (int)($_GET['p']  ?? 1);
    $count  = $pdo->query("SELECT COUNT(*) as count FROM Membre")->fetch();
    $count_inversion = (int)($count['count']);
    $offset = ($page -1) * $limit;
    $number_page= ceil($count_inversion / $limit);
    $triid = 'DESC';
    $sql .= " ORDER BY id $triid LIMIT $limit OFFSET $offset";
    $views = $pdo->query($sql);
    $rows = $views->fetchAll();
    $count = $formulaire->count('Membre','');


?>


<div class="w-100  m-2" >
        <div class="border shadow w-100 rounded d-flex align-items-center justify-content-between" style="height: 70px;">
            <form action="" method="POST">
                <div>
                    <input type="search" name="q" class="form-control-color mx-3" placeholder="Recherche" style="width: 220px;">
                    <input type="submit" class="btn btn-outline-dark " name="search" value="Recherche" style="height: 45px;">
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

        <div class="container mt-5">
            <div class="row">
                <div class="col-md-8 text-center">
                    <table class="table table-stripped text-center border-bouttom border-dark table-hover">
                        <thead class="fw-bold text-danger">
                            <tr>
                                <th>Membre</th>
                                <th>Age</th>
                                <th>Adresse</th>
                                <th>Sexe</th>
                                <th>Tel</th>
                                <th>Inscription</th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach($rows as $row): ?>
                                <tr>
                                    <td><?= $row['Nom'].' '.$row['Prenom'] ?></td>
                                    <td><?= $row['Age'].' '.'ans' ?></td>
                                    <td><?= $row['Adresse'] ?></td>
                                    <td><?= $row['Sexe'] ?></td>
                                    <td><?= $row['Tel'] ?></td>
                                    <td><?= $row['DateSub'] ?></td>
                                    <td class="d-flex">
                                        <a href="?modif=<?= $row['id'] ?>"><i class="fa fa-edit mx-2" style="color: darkgreen;" title="Modifier"></i></a>
                                        <a href="GenerationBadge.php?badge=<?= $row['id'] ?>" ><i class="fa fa-id-badge mx-2" title="Badge" style="color: blue;"></i></a>
                                        <a href="?idsupprime=<?= $row['id'] ?>" ><i class="fa fa-trash mx-2" title="Suprimer" style="color: red;"></i></a>
                                    </td>
                                </tr>
                            <?php endforeach ?>
                        </tbody>
                        <tfoot>
                            <tr class="fw-bold">
                                <td class="bg-dark"></td>
                                <td class="bg-dark"></td>
                                <td class="bg-dark"></td>
                                <td class="bg-dark text-light">Total Membre :</td>
                                <td class="bg-dark text-danger"><?= $count['count'].' personnes' ?></td>
                                <td class="bg-dark"></td>
                            </tr>
                        </tfoot>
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

                
                <div class="col-md-4 text-center">
                    <form action="" method="post" class="border shadow rounded p-3 ">
                        <h4 class="fw-bold text-start border-bottom w-75 border-danger " style="font-family: 'Trebuchet MS', 'Lucida Sans Unicode', 'Lucida Grande', 'Lucida Sans', Arial, sans-serif;">
                            Nouveau Membre
                        </h4>

                        <input required type="text" class="form-control-color w-100 px-3 py-4 my-2" placeholder="Nom" name="nom" value="<?= $membreSelect['Nom'] ?? '' ?>">
                        <input required type="text" class="form-control-color w-100 px-3 py-4 my-2" placeholder="Prenom" name="prenom" value="<?= $membreSelect['Prenom'] ?? '' ?>">
                        <input required type="number" class="form-control-color w-100 px-3 py-4 my-2" placeholder="Age" name="age" value="<?= $membreSelect['Age'] ?? '' ?>">
                        <input required type="text" class="form-control-color w-100 px-3 py-4 my-2" placeholder="Adresse" name="adr" value="<?= $membreSelect['Adresse'] ?? '' ?>">
                        <select name="sexe" class="form-control w-100 px-3 py-3 my-2">
                            <option value="" disabled selected>Sexe</option>
                            <option value="1">Homme</option>
                            <option value="2">Femme</option>
                        </select>
                        <input required type="text" class="form-control-color w-100 px-3 py-4 my-2" placeholder="Telephone" name="tel" value="<?= $membreSelect['Tel'] ?? '' ?>">
                        <input type="date" id="now" class="form-control-color w-100 px-3 py-4 my-2" name="date" readonly>  
                        <input type="submit" class="btn btn-danger w-100 mt-2" value="<?= $membreSelect['id'] ? 'Modifier' : 'Ajouter' ?>" name="<?= $membreSelect['id'] ? 'Modifier' : 'Ajouter' ?>">
                    </form>
                </div>
            </div>
        </div>
    </div>

<script src="../Assets/js/date.js"></script>
<?php require 'layout/footer.php' ?>