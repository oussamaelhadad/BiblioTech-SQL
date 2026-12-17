SELECT *
FROM ouvrage
WHERE nombre_exemplaires > 0
ORDER BY titre ASC
LIMIT 10;

SELECT
    pret.id_pret,
    adherent.nom,
    adherent.prenom,
    ouvrage.titre,
    pret.date_sortie,
    pret.date_retour_prevue,
    pret.date_retour_reelle
FROM pret
INNER JOIN adherent
    ON pret.id_adherent = adherent.id_adherent
INNER JOIN ouvrage
    ON pret.id_ouvrage = ouvrage.id_ouvrage
ORDER BY pret.date_sortie DESC;

SELECT
    ouvrage.id_ouvrage,
    ouvrage.titre
FROM ouvrage
LEFT JOIN pret
    ON ouvrage.id_ouvrage = pret.id_ouvrage
WHERE pret.id_pret IS NULL;


SELECT
    ouvrage.titre,
    COUNT(pret.id_pret) AS total_prets
FROM ouvrage
LEFT JOIN pret
    ON ouvrage.id_ouvrage = pret.id_ouvrage
GROUP BY ouvrage.id_ouvrage, ouvrage.titre
ORDER BY total_prets DESC;


SELECT
    adherent.id_adherent,
    adherent.nom,
    adherent.prenom,
    COUNT(pret.id_pret) AS total_prets
FROM adherent
INNER JOIN pret
    ON adherent.id_adherent = pret.id_adherent
GROUP BY
    adherent.id_adherent,
    adherent.nom,
    adherent.prenom
HAVING COUNT(pret.id_pret) > 2
ORDER BY total_prets DESC;



SELECT
    categorie.libelle,
    SUM(ouvrage.nombre_exemplaires) AS total_exemplaires
FROM categorie
INNER JOIN ouvrage_categorie
    ON categorie.id_categorie = ouvrage_categorie.id_categorie
INNER JOIN ouvrage
    ON ouvrage_categorie.id_ouvrage = ouvrage.id_ouvrage
GROUP BY categorie.id_categorie, categorie.libelle
ORDER BY total_exemplaires DESC;



SELECT
    categorie.libelle,
    AVG(ouvrage.nombre_exemplaires) AS moyenne_exemplaires
FROM categorie
INNER JOIN ouvrage_categorie
    ON categorie.id_categorie = ouvrage_categorie.id_categorie
INNER JOIN ouvrage
    ON ouvrage_categorie.id_ouvrage = ouvrage.id_ouvrage
GROUP BY categorie.id_categorie, categorie.libelle
HAVING AVG(ouvrage.nombre_exemplaires) > 3;



SELECT adherents.nom, pret.id_ouvrage, ouvrage.titre
FROM adherents
INNER JOIN pret
ON adherents.id_adherent = pret.id_adherent
INNER JOIN ouvrage
ON ouvrage.id_ouvrage = pret.id_ouvrage
ORDER BY ouvrage.titre ASC;