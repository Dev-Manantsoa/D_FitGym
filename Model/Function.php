<?php
function Title(string $lien ,string $icon, string $titre){
    if(basename($_SERVER['SCRIPT_NAME']) === $lien){
        $li ="active"; 
    }else{
        $li =""; 
    }
        return <<<html
        <li class="$li">
            <a href="$lien">
                <i class="fas $icon"></i>
                <span>$titre</span>
            </a>
        </li>
    html;
    }
    // <?= Title('SearchDate.php','fa-history', 'Historique') ?>

            
