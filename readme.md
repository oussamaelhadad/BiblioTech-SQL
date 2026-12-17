# 📚 Gestion d'une Médiathèque

## 📌 Présentation du projet

Ce projet consiste à concevoir et développer une base de données relationnelle pour la gestion d'une médiathèque.

L'objectif est de centraliser les informations concernant les adhérents, les ouvrages, les catégories et les prêts afin de faciliter le travail des bibliothécaires et le suivi de l'activité par le responsable.

La base de données est réalisée avec **MySQL**.

## 🎯 Objectifs du projet

- Gérer les adhérents de la médiathèque.
- Gérer les ouvrages et leurs catégories.
- Enregistrer les prêts et les retours.
- Suivre les retards de restitution.
- Effectuer des recherches et des statistiques SQL.
- Garantir la cohérence et l'intégrité des données.

## 🛠️ Technologies utilisées

- **SGBD :** MySQL
- **Outil de gestion :** MySQL Workbench
- **Conteneurisation :** Docker (si utilisé)
- **Modélisation :** ERD
- **Versionnement :** Git & GitHub

## 🗂️ Structure du projet

```text
mediatheque/
│
├── schema.sql
├── data.sql
├── queries.sql
├── README.md
│
└── docs/
    ├── ERD.png
    └── captures/
```

## 🗄️ Modèle de données

La base de données contient cinq tables principales :

| Table | Description |
|---|---|
| `adherents` | Informations des adhérents |
| `ouvrages` | Informations des ouvrages |
| `categories` | Catégories des ouvrages |
| `pret` | Historique des prêts et retours |
| `ouvrage_categorie` | Table pivot entre ouvrages et catégories |

### Relations entre les tables

- Un adhérent peut effectuer plusieurs prêts (1:N).
- Un ouvrage peut être concerné par plusieurs prêts (1:N).
- Un ouvrage peut appartenir à plusieurs catégories.
- Une catégorie peut contenir plusieurs ouvrages (N:N).
- La table `ouvrage_categorie` permet de gérer la relation N:N.

## ⚙️ Installation et configuration

### Prérequis

- MySQL Server installé localement ou via Docker.
- MySQL Workbench (facultatif).
- Git.

### 1. Cloner le projet

```bash
git clone https://github.com/oussamaelhadad/BiblioTech-SQL.git
```

```bash
cd mediatheque
```

### 2. Créer la structure de la base de données

Ouvrir MySQL Workbench ou le terminal MySQL, puis exécuter :

```sql
SOURCE schema.sql;
```

### 3. Insérer les données de test

```sql
SOURCE data.sql;
```

### 4. Exécuter les requêtes SQL

```sql
SOURCE queries.sql;
```

## 📊 Requêtes SQL

Le fichier `queries.sql` contient des requêtes permettant de répondre aux besoins de la médiathèque :

- Afficher les ouvrages disponibles.
- Rechercher les prêts avec les informations des adhérents et des ouvrages.
- Identifier les ouvrages jamais empruntés.
- Afficher les prêts en retard.
- Compter le nombre de prêts par adhérent.
- Compter les emprunts par ouvrage.
- Calculer des statistiques avec `SUM()` et `AVG()`.
- Filtrer les résultats avec `GROUP BY` et `HAVING`.

## 🔒 Contraintes et intégrité des données

Plusieurs contraintes sont utilisées pour garantir la fiabilité de la base :

- `PRIMARY KEY` : identifier chaque enregistrement.
- `FOREIGN KEY` : garantir les relations entre les tables.
- `NOT NULL` : empêcher les valeurs obligatoires d'être vides.
- `UNIQUE` : éviter les doublons d'ISBN et d'adresses email.
- `DEFAULT` : définir des valeurs par défaut.
- `CHECK` : contrôler certaines valeurs.
- `ON DELETE CASCADE / RESTRICT` : gérer les suppressions selon les relations.

## 🧪 Tests

Des tests manuels sont effectués pour vérifier :

- La création correcte des tables.
- L'insertion des données.
- Le fonctionnement des relations.
- Le refus des emails et ISBN en double.
- Le respect des contraintes `CHECK`.
- Le comportement des règles de suppression.
- Le bon fonctionnement des requêtes SQL.

## 👨‍💻 Auteur

**Oussama El Hadad**

Projet réalisé dans le cadre de la formation **YouCode**.

## 📅 Date de réalisation

Décembre 2026.