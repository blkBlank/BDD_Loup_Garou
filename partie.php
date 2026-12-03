<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Jeu en Développement</title>
</head>
<body>

    <div class="moon"></div>
    <h1>Ce jeu est encore en développement !</h1>
    <p>Restez à l'écoute pour des mises à jour et une date de sortie.</p>
    <a href="index.php" class="button">Retour à l'index</a>

    <style>

        body {
            color: #fff;
            background-color: #1a1a2e;
            text-align: center;
            margin-top: 15%;
            flex-direction: column;
             margin: 0;
            height: 70vh;
            background: linear-gradient(to bottom, #1e1e2e, #000);
        }

        .moon {
            width: 150px;
            height: 150px;
            background-color: #f0f0f0;
            border-radius: 50%;
            box-shadow: 0 0 20px 5px #f0f0f0;
            margin-top: 15%;
            margin-left: 46%;
        }

        h1 {
            font-size: 150%;
            text-shadow: 0 0 10px rgba(255, 255, 255, 0.8);
            margin-bottom: 10px;
        }

        p {
            font-size: 150%;
            color: #d4d4d4;
        }

        .button {
            margin-top: 20px;
            padding: 10px 20px;
            background: #2b2b52;
            color: #fff;
            border-radius: 5px;
        }

        .button:hover {
            background: #3f3f77;
        }
        
    </style>
</body>
</html>