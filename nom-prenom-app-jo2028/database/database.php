<?php
// "Paramètres de connexion pour InfinityFree (basés sur ta capture d'écran)."

// "L'hôte MySQL indiqué sur ton panneau."
$host = "localhost";

// "Le nom complet de ta base de données."
$dbname = "macuh_pierre_jo2028";

// "Ton nom d'utilisateur MySQL."
$username = "root";

// "ATTENTION : Remplace le texte ci-dessous par ton VRAI mot de passe du vPanel (clique sur l'œil pour le voir)."
$password = "root";

try {
    // "Création de la connexion PDO avec ces nouvelles informations."
    $connexion = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8", $username, $password);

    // "Configuration des erreurs pour le débogage."
    $connexion->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    // "Affichage de l'erreur si la connexion échoue."
    echo "Erreur de connexion à la base de données : " . $e->getMessage();
}

// "Affichage des erreurs PHP (à retirer une fois que tout marche bien)."
error_reporting(E_ALL);
ini_set("display_errors", 1);
?>