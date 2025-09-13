<?php 
require 'dashbord.php';
require '../Model/connection.php';
require '../Model/ConfigSports.php';
$sports = new ConfigSports($pdo);
$countMembre = $sports->Count('Membre');
?>

<div class="w-100  my-2" >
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

        <div class="container">
            <div class="row">
                <div class="col-md-8"></div>
                <div class="col-md-4">
                </div>
            </div>
        </div>
        <div class="dash">
            <div class="title">
                <h1>Tableau de bord - Salle de sport</h1>
            </div>

            <div class="dashboard">
                <div class="card">
                <img src="../Assets/Img/5.png" alt="altère">
                <h2>Client aujourd'hui</h2>
                <p><?php echo countClient()['nbre']." personnes" ?></p>
                </div>
                <div class="card">
                <img src="../Assets/Img/8.png" alt="coach">
                <h2>Membre FitGym</h2>
                <p><?php echo $countMembre['count']." personnes" ?></p>
                </div>
                <div class="card">
                <img src="../Assets/Img/2331939.png" alt="employé">
                <h2>Abonnement en cours</h2>
                <p><?php echo countAbonnement()['nbre']." personnes" ?></p>
                </div>
                <div class="card">
                <img src="../Assets/Img/3135706.png" alt="argent">
                <h2>Recettes aujourd'hui</h2>
                <p><?php echo countPayement()." Ariary" ?></p>
                </div>
            </div>
            <div class="graphe">
                                
                <?php

                // 1. Récupérer les types d'abonnement
                $abonnementQuery = $pdo->query("
                    SELECT a.TypeAbonnement, COUNT(*) as total
                    FROM clientabonnement ca
                    JOIN abonnement a ON ca.idAbonnement = a.id
                    GROUP BY a.TypeAbonnement
                ");
                $abonnementData = [];
                while ($row = $abonnementQuery->fetch(PDO::FETCH_ASSOC)) {
                    $abonnementData[] = $row;
                }

                // 2. Récupérer les revenus par coach
                $coachQuery = $pdo->query("
                    SELECT c.Nom, SUM(s.Payer) as total
                    FROM seance s
                    JOIN coach c ON s.idCoach = c.id
                    GROUP BY c.Nom
                ");
                $coachData = [];
                while ($row = $coachQuery->fetch(PDO::FETCH_ASSOC)) {
                    $coachData[] = $row;
                }
                ?>
                    <!-- <script src="https://cdn.jsdelivr.net/npm/chart.js"></script> -->
                    <script src="../Assets/js/package/dist/chart.js"></script>
                    <script src="../Assets/js/package/dist/chart.umd.js"></script>

                    <style>
                        body {
                            font-family: 'Segoe UI', sans-serif;
                            background-color: #f5f5f5;
                            
                        }
                        h2 {
                            text-align: center;
                            color: #333;
                        }
                        .chart-container {
                            display: flex;
                            justify-content: space-around;
                            flex-wrap: wrap;
                            gap: 30px;
                            margin-top: 40px;
                        }
                        .chart-box {
                            background-color: white;
                            padding: 20px;
                            border-radius: 12px;
                            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
                            width: 45%;
                            min-width: 300px;
                        }
                    </style>
                <div class="chart-container">
                    <div class="chart-box">
                        <canvas id="abonnementChart"></canvas>
                    </div>
                    <div class="chart-box">
                        <canvas id="coachRevenueChart"></canvas>
                    </div>
                </div>

                <script>
                    // Données PHP -> JavaScript
                    const abonnementLabels = <?= json_encode(array_column($abonnementData, 'TypeAbonnement')) ?>;
                    const abonnementValues = <?= json_encode(array_column($abonnementData, 'total')) ?>;

                    const coachLabels = <?= json_encode(array_column($coachData, 'Nom')) ?>;
                    const coachValues = <?= json_encode(array_column($coachData, 'total')) ?>;

                    // Graphique 1 - Abonnements
                    new Chart(document.getElementById('abonnementChart'), {
                        type: 'pie',
                        data: {
                            labels: abonnementLabels,
                            datasets: [{
                                label: 'Type d’abonnement',
                                data: abonnementValues,
                                backgroundColor: ['#36A2EB', 'yellow'],
                            }]
                        },
                        options: {
                            responsive: true,
                            plugins: {
                                title: {
                                    display: true,
                                    text: 'Répartition des types d’abonnement'
                                }
                            }
                        }
                    });

                    // Graphique 2 - Revenus coach
                    new Chart(document.getElementById('coachRevenueChart'), {
                        type: 'bar',
                        data: {
                            labels: coachLabels,
                            datasets: [{
                                label: 'Revenus (Ar)',
                                data: coachValues,
                                backgroundColor: 'purple'
                            }]
                        },
                        options: {
                            responsive: true,
                            plugins: {
                                title: {
                                    display: true,
                                    text: 'Revenus générés par coach'
                                }
                            },
                            scales: {
                                y: {
                                    beginAtZero: true
                                }
                            }
                        }
                    });
                </script>
            </div>
        </div>
</div>



<?php require 'layout/footer.php' ?>