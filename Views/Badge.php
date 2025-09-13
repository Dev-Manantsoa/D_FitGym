<?php
$imagePath = '../Assets/Img/images (1).png';
$imageData = base64_encode(file_get_contents($imagePath));
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Badge Membre</title>
</head>
<body>
    <div style="width: 559px; height: 208px; box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); display: flex; flex-direction: row;">
        <div style="flex: 1; text-align: center; padding: 10px;">
            <img src="data:image/png;base64,<?= $imageData ?>" style="width: 120px; height: 120px; border-radius: 50%;" alt="Image Profil">
            <p style="text-align: left;">
            <?php foreach($badge as $row): ?>
                <strong>Nom : </strong><?= $row['Nom'] ?> <br>
                <strong>Prenom : </strong><?= $row['Prenom'] ?> <br>
                <strong>Adresse : </strong><?= $row['Adresse'] ?> <br>
                <strong>Age : </strong><?= $row['Age'] ?> ans <br>
                <strong>Telephone : </strong><?= $row['Tel'] ?> <br>
            <?php endforeach ?>
            </p>
            <div style="font-size: 22px;">
                <label>Fit</label><label style="color: red;">Gym</label>
            </div>
        </div>
    </div>
</body>
</html>

