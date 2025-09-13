
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="../Assets/boostrap/css/bootstrap.min.css">
    <link rel="stylesheet" href="../Assets/Css/style.css">
    <link rel="stylesheet" href="../Assets/FontAwesome/css/all.min.css">
    <title><?= basename($_SERVER['SCRIPT_NAME']) ?? 'FitGym' ?></title>
    <style>
    .dash {
      font-family: 'Segoe UI', sans-serif;
      margin: 0;
      padding: 40px;
      background-color: white;
      color: #fff;
    }
    .title {
      text-align: center;
      margin-bottom: 40px;
    }
    .title h1 {
      font-size: 2.5em;
      color: black;
    }
    .dashboard {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
      gap: 30px;
    }
    .card {
      background: black;
      border-radius: 20px;
      padding: 20px;
      text-align: center;
      box-shadow: 0 5px 15px rgba(0, 0, 0, 0.4);
      transition: transform 0.3s ease;
    }
    .card:hover {
      transform: translateY(-5px);
    }
    .card img {
      width: 60px;
      height: 60px;
      margin-bottom: 15px;
    }
    .card h2 {
      margin: 0;
      font-size: 1.4em;
      color: #ffd700;
    }
    .card p {
      font-size: 2em;
      margin: 10px 0 0;
      font-weight: bold;
      color: #00e0ff;
    }
  </style>
</head>
<body>