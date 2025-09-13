<?php
class ConfigSports{
    private $pdo;

    public function __construct(PDO $pdo)
    {
        $this->pdo = $pdo;
    }

    public function Add(string $tables,...$args)
    {
        $placesql = implode(',',array_fill(0,count($args),'?'));
        $sql = "INSERT INTO $tables VALUES (NULL,$placesql)";
        $query = $this->pdo->prepare($sql);
        $query->execute($args);
    }

    public function Count(string $tables,string $condition = '')
    {
        $sql = "SELECT COUNT(*) as count FROM $tables  $condition";
        return $this->pdo->query($sql)->fetch();
    }

    public function select(string $tables,string $condition = null)
    {
        $sql = "SELECT *FROM $tables  $condition";
        return $this->pdo->query($sql);
    }


    public function delete(string $tables,int $id)
    {
        $sql = "DELETE FROM $tables WHERE id = :id";
        $query = $this->pdo->prepare($sql);
        $query->execute(array(
        'id'=> $id
    ));
   }


    public function ModifyMembre(string $tables ,int $id,array $columns,...$args)
    {
        $setcles = implode(" = ?, ",$columns)." = ?";
        $sql = "UPDATE $tables SET $setcles WHERE id = ?";
        $query = $this->pdo->prepare($sql);
        $query->execute([...$args,$id]);       
    }
}


function countClient()
{
    $sql = "SELECT COUNT(*) AS nbre FROM seance WHERE DATE(DateSeance) = CURDATE()";

    $req = $GLOBALS['pdo']->prepare($sql);

    $req->execute();

    return $req->fetch();
}



function countAbonnement()
{
    
    $now = date('Y-m-d');
    $sql = "SELECT COUNT(*) AS nbre FROM clientabonnement  WHERE debutdate <= '$now' AND debutfin >= '$now'";

    $req = $GLOBALS['pdo']->prepare($sql);

    $req->execute();

    return $req->fetch();
}

function countPayement()
{
    $sql = "SELECT SUM(Payer) AS nbre FROM seance WHERE DATE(DateSeance) = CURDATE()";

    $req = $GLOBALS['pdo']->prepare($sql);

    $req->execute();
    $paye = $req->fetch();
    if($paye['nbre'] > 0){
        $payer = $paye['nbre'];
    }else{
        $payer = 0;
    }
    return $payer;
}
