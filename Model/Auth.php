<?php
require 'Admin.php';


class Auth{
    private $pdo;

    public function __construct(PDO $pdo)
    {
        $this->pdo = $pdo;
    }

    public function login(string $admin ,string $password) :?admin
    {
        $query = $this->pdo->prepare("SELECT *FROM Admin WHERE Admin = :admin AND Password = :password");
        $query->execute([
            'admin' => $admin,
            'password' => $password   
        ]);
        $user = $query->fetchObject(Admin::class);
        if($user == false){
            return null;
        }else{
            if(session_status() === PHP_SESSION_NONE)
            {
                session_start();
            }
            $_SESSION['id'] = $user->id;
            $_SESSION['admin'] = $admin;
            return $user;
        }
    }
}