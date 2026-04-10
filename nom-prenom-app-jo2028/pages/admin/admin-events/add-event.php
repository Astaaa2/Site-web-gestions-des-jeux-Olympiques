<?php
session_start();
require_once("../../../database/database.php");

// "Vérification de sécurité."
if (!isset($_SESSION['login'])) {
    header('Location: ../../../index.php');
    exit();
}

// "TRAITEMENT DU FORMULAIRE"
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // "Je récupère les données."
    $nom = filter_input(INPUT_POST, 'nom_epreuve', FILTER_SANITIZE_SPECIAL_CHARS);
    $date = $_POST['date_epreuve'];
    $heure = $_POST['heure_epreuve'];
    $id_sport = filter_input(INPUT_POST, 'id_sport', FILTER_VALIDATE_INT);
    $id_lieu = filter_input(INPUT_POST, 'id_lieu', FILTER_VALIDATE_INT);

    // "Vérification CSRF."
    if (empty($_SESSION['csrf_token'])) { $_SESSION['csrf_token'] = bin2hex(random_bytes(32)); }

    if (!isset($_POST['csrf_token']) || !hash_equals($_SESSION['csrf_token'], $_POST['csrf_token'])) {
        $_SESSION['error'] = "Token invalide.";
    } elseif (empty($nom) || empty($date) || empty($heure) || empty($id_sport) || empty($id_lieu)) {
        $_SESSION['error'] = "Tous les champs sont obligatoires.";
    } else {
        try {
            // "VÉRIFICATION ANTI-DOUBLON : Je vérifie si une épreuve a déjà le même NOM, la même DATE et la même HEURE."
            $check = $connexion->prepare("SELECT id_epreuve FROM EPREUVE WHERE nom_epreuve = :nom AND date_epreuve = :date AND heure_epreuve = :heure");
            $check->execute([':nom' => $nom, ':date' => $date, ':heure' => $heure]);

            if ($check->rowCount() > 0) {
                // "Si c'est le cas, c'est un doublon, je bloque."
                $_SESSION['error'] = "Une épreuve porte déjà ce nom à cette date et cette heure.";
            } else {
                // "Sinon, j'ajoute l'épreuve."
                $query = "INSERT INTO EPREUVE (nom_epreuve, date_epreuve, heure_epreuve, id_sport, id_lieu) VALUES (:nom, :date, :heure, :sport, :lieu)";
                $stmt = $connexion->prepare($query);
                $stmt->execute([':nom' => $nom, ':date' => $date, ':heure' => $heure, ':sport' => $id_sport, ':lieu' => $id_lieu]);
                
                $_SESSION['success'] = "Épreuve ajoutée.";
                header("Location: manage-events.php");
                exit();
            }
        } catch (PDOException $e) {
            $_SESSION['error'] = "Erreur : " . $e->getMessage();
        }
    }
}

// "PRÉPARATION DE L'AFFICHAGE"
try {
    $sports = $connexion->query("SELECT * FROM SPORT ORDER BY nom_sport")->fetchAll(PDO::FETCH_ASSOC);
    $lieux = $connexion->query("SELECT * FROM LIEU ORDER BY nom_lieu")->fetchAll(PDO::FETCH_ASSOC);
} catch (PDOException $e) {
    $_SESSION['error'] = "Erreur chargement données : " . $e->getMessage();
}
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="../../../css/normalize.css">
    <link rel="stylesheet" href="../../../css/styles-computer.css">
    <link rel="stylesheet" href="../../../css/styles-responsive.css">
    <title>Ajouter une Épreuve</title>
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
        <h1>Ajouter une Épreuve</h1>
        <?php if (isset($_SESSION['error'])) { echo '<p style="color: red;">' . $_SESSION['error'] . '</p>'; unset($_SESSION['error']); } ?>

        <form action="add-event.php" method="post">
            <input type="hidden" name="csrf_token" value="<?php echo $_SESSION['csrf_token']; ?>">
            
            <label>Nom de l'épreuve :</label>
            <input type="text" name="nom_epreuve" required>

            <label>Date :</label>
            <input type="date" name="date_epreuve" required>

            <label>Heure :</label>
            <input type="time" name="heure_epreuve" required>

            <label>Sport :</label>
            <select name="id_sport" required>
                <option value="">Sélectionnez un sport</option>
                <?php foreach ($sports as $sport): ?>
                    <option value="<?php echo $sport['id_sport']; ?>"><?php echo htmlspecialchars($sport['nom_sport']); ?></option>
                <?php endforeach; ?>
            </select>

            <label>Lieu :</label>
            <select name="id_lieu" required>
                <option value="">Sélectionnez un lieu</option>
                <?php foreach ($lieux as $lieu): ?>
                    <option value="<?php echo $lieu['id_lieu']; ?>"><?php echo htmlspecialchars($lieu['nom_lieu']); ?></option>
                <?php endforeach; ?>
            </select>

            <input type="submit" value="Ajouter">
        </form>
    </main>
    <footer>
        <figure><img src="../../../img/logo-jo.png" alt="logo JO"></figure>
    </footer>
</body>
</html>