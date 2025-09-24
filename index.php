<?php
require_once 'config.php';
include_once 'class/class.php';

?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/style.css">
    <title>Skills Front End</title>
</head>

<body>
    <div class="cards-container">
        <?php
        $adultCards = functions::GetAdultCards();
        functions::showAdultCards($adultCards);
        ?>
    </div>
    <div class="cards-field">
        <?php
            $childCards = functions::GetChildCards();
            functions::showChildCards($childCards);
        ?>
    </div>
</body>
<script src="js/script.js" defer></script>

</html>