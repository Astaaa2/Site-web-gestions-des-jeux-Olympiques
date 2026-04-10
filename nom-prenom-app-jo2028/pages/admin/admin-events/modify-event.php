<?php
session_start();
require_once("../../../database/database.php");

// "Sécurité."
if (!isset($_SESSION['login'])) {
    header('Location: ../../../index.php');
    exit();
}

$id_epreuve = filter_input(INPUT_GET, 'id_epreuve', FILTER_VALIDATE_INT);

// "TRAITEMENT DE LA MISE À JOUR"
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $id_epreuve = filter_input(INPUT_POST, 'id_epreuve', FILTER_VALIDATE_INT);
    $nom = filter_input(INPUT_POST, 'nom_epreuve', FILTER_SANITIZE_SPECIAL_CHARS);
    $date = $_POST['date_epreuve'];
    $heure = $_POST['heure_epreuve'];
    $id_sport = filter_input(INPUT_POST, 'id_sport', FILTER_VALIDATE_INT);
    $id_lieu = filter_input(INPUT_POST, 'id_lieu', FILTER_VALIDATE_INT);

    if (!isset($_POST['csrf_token']) || !hash_equals($_SESSION['csrf_token'], $_POST['csrf_token'])) {
        $_SESSION['error'] = "Token invalide.";
    } else {
        try {
            // "VÉRIFICATION ANTI-DOUBLON : Je vérifie si une AUTRE épreuve (id différent) a déjà ces infos (Nom + Date + Heure)."
            $check = $connexion->prepare("SELECT id_epreuve FROM EPREUVE WHERE nom_epreuve = :nom AND date_epreuve = :date AND heure_epreuve = :heure AND id_epreuve != :id");
            $check->execute([':nom' => $nom, ':date' => $date, ':heure' => $heure, ':id' => $id_epreuve]);

            if ($check->rowCount() > 0) {
                $_SESSION['error'] = "Une épreuve porte déjà ce nom à cette date et cette heure.";
            } else {
                // "Si pas de doublon, je mets à jour."
                $query = "UPDATE EPREUVE SET nom_epreuve=:nom, date_epreuve=:date, heure_epreuve=:heure, id_sport=:sport, id_lieu=:lieu WHERE id_epreuve=:id";
                $stmt = $connexion->prepare($query);
                $stmt->execute([':nom'=>$nom, ':date'=>$date, ':heure'=>$heure, ':sport'=>$id_sport, ':lieu'=>$id_lieu, ':id'=>$id_epreuve]);
                
                $_SESSION['success'] = "Épreuve modifiée.";
                header("Location: manage-events.php");
                exit();
            }
        } catch (PDOException $e) {
            $_SESSION['error'] = "Erreur : " . $e->getMessage();
        }
    }
}

// "RÉCUPÉRATION DONNÉES"
try {
    $stmt = $connexion->prepare("SELECT * FROM EPREUVE WHERE id_epreuve = :id");
    $stmt->execute([':id' => $id_epreuve]);
    $event = $stmt->fetch(PDO::FETCH_ASSOC);

    $sports = $connexion->query("SELECT * FROM SPORT ORDER BY nom_sport")->fetchAll(PDO::FETCH_ASSOC);
    $lieux = $connexion->query("SELECT * FROM LIEU ORDER BY nom_lieu")->fetchAll(PDO::FETCH_ASSOC);
} catch (PDOException $e) {
    $_SESSION['error'] = "Erreur : " . $e->getMessage();
}
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="../../../css/normalize.css">
    <link rel="stylesheet" href="../../../css/styles-computer.css">
    <link rel="stylesheet" href="../../../css/styles-responsive.css">
    <title>Modifier une Épreuve</title>
</head>
<body>
    <header>
        <nav>
            <ul class="menu">
                <li><a href="../admin.php">Accueil</a></li>
                <li><a href="manage-events.php">Gestion Calendrier</a></li>
                <li><a href="../../logout.php">Déconnexion</a></li>
            </ul>
        </nav>
    </header>

    <main>
        <h1>Modifier une Épreuve</h1>
        <?php if (isset($_SESSION['error'])) { echo '<p style="color: red;">' . $_SESSION['error'] . '</p>'; unset($_SESSION['error']); } ?>

        <form action="modify-event.php" method="post">
            <input type="hidden" name="csrf_token" value="<?php echo $_SESSION['csrf_token']; ?>">
            <input type="hidden" name="id_epreuve" value="<?php echo $event['id_epreuve']; ?>">

            <label>Nom :</label>
            <input type="text" name="nom_epreuve" value="<?php echo htmlspecialchars($event['nom_epreuve']); ?>" required>

            <label>Date :</label>
            <input type="date" name="date_epreuve" value="<?php echo $event['date_epreuve']; ?>" required>

            <label>Heure :</label>
            <input type="time" name="heure_epreuve" value="<?php echo $event['heure_epreuve']; ?>" required>

            <label>Sport :</label>
            <select name="id_sport" required>
                <?php foreach ($sports as $sport): ?>
                    <option value="<?php echo $sport['id_sport']; ?>" <?php echo ($sport['id_sport'] == $event['id_sport']) ? 'selected' : ''; ?>>
                        <?php echo htmlspecialchars($sport['nom_sport']); ?>
                    </option>
                <?php endforeach; ?>
            </select>

            <label>Lieu :</label>
            <select name="id_lieu" required>
                <?php foreach ($lieux as $lieu): ?>
                    <option value="<?php echo $lieu['id_lieu']; ?>" <?php echo ($lieu['id_lieu'] == $event['id_lieu']) ? 'selected' : ''; ?>>
                        <?php echo htmlspecialchars($lieu['nom_lieu']); ?>
                    </option>
                <?php endforeach; ?>
            </select>

            <input type="submit" value="Modifier">
        </form>
    </main>
    <footer>
        <figure><img src="../../../img/logo-jo.png" alt="logo JO"></figure>
    </footer>
</body>
</html>