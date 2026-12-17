CREATE DATABASE mediatheque;

USE mediatheque;

CREATE TABLE adherents (
    id_adherent BIGINT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    telephone VARCHAR(30) NOT NULL,
    date_inscription DATE NOT NULL DEFAULT (CURRENT_DATE),
    statut VARCHAR(10) NOT NULL DEFAULT 'actif',

    CHECK (statut IN ('actif', 'suspendu'))
) ENGINE=InnoDB;

CREATE TABLE ouvrage (
    id_ouvrage BIGINT PRIMARY KEY AUTO_INCREMENT,
    titre VARCHAR(250) NOT NULL,
    auteur VARCHAR(150) NOT NULL,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    annee_publication SMALLINT NOT NULL,
    nombre_exemplaires INT NOT NULL DEFAULT 0,

    CHECK (nombre_exemplaires >= 0),
    CHECK (annee_publication > 0)
) ENGINE=InnoDB;

CREATE TABLE categorie (
    id_categorie BIGINT PRIMARY KEY AUTO_INCREMENT,
    libelle VARCHAR(100) UNIQUE NOT NULL,
    description TEXT NULL
) ENGINE=InnoDB;

CREATE TABLE pret (
    id_pret BIGINT PRIMARY KEY AUTO_INCREMENT,
    date_sortie DATE NOT NULL,
    date_retour_prevue DATE NOT NULL,
    date_retour_reelle DATE NULL,

    id_adherent BIGINT NOT NULL,
    id_ouvrage BIGINT NOT NULL,

    FOREIGN KEY (id_adherent)
        REFERENCES adherents(id_adherent)
        ON DELETE RESTRICT,

    FOREIGN KEY (id_ouvrage)
        REFERENCES ouvrage(id_ouvrage)
        ON DELETE RESTRICT,

    CHECK (date_retour_prevue >= date_sortie),
    CHECK (
        date_retour_reelle IS NULL
        OR date_retour_reelle >= date_sortie
    )
) ENGINE=InnoDB;

CREATE TABLE ouvrage_categorie (
    id_ouvrage BIGINT NOT NULL,
    id_categorie BIGINT NOT NULL,

    PRIMARY KEY (id_ouvrage, id_categorie),

    FOREIGN KEY (id_ouvrage)
        REFERENCES ouvrage(id_ouvrage)
        ON DELETE CASCADE,

    FOREIGN KEY (id_categorie)
        REFERENCES categorie(id_categorie)
        ON DELETE CASCADE
) ENGINE=InnoDB;