<?php
require "config.php";

class Functions
{
    public static function GetAdultCards()
    {
        global $pdo;
        $stmt = $pdo->prepare("SELECT * FROM cards WHERE age_group = 'adult'");
        $stmt->execute();
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    public static function GetChildCards()
    {
        global $pdo;
        $stmt = $pdo->prepare("SELECT * FROM cards WHERE age_group = 'child'");
        $stmt->execute();
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    public static function showChildCards($childCards)
    {
        if (!empty($childCards)) {
            foreach ($childCards as $childCard) {
                echo '
            <div class="card card-child">
                <div class="card-inner">
                    <div class="card-front">
                        <img src="animalcards/' . htmlspecialchars($childCard['image']) . '" alt="' . htmlspecialchars($childCard['name']) . '">
                    </div>
                </div>
            </div>';
            }
        } else {
            echo "<p>No child cards available.</p>";
        }
    }

    public static function showAdultCards($adultCards)
    {
        if (!empty($adultCards)) {
            foreach ($adultCards as $adultCard) {
                echo '
            <div class="card card-adult">
                <div class="card-inner">
                    <div class="card-front">
                        <img src="backside.png" alt="Kaart achterkant">
                    </div>
                    <div class="card-back">
                        <img src="animalcards/' . htmlspecialchars($adultCard['image']) . '" alt="' . htmlspecialchars($adultCard['name']) . '">
                    </div>
                </div>
            </div>';
            }
        } else {
            echo "<p>No adult cards available.</p>";
        }
    }
}
