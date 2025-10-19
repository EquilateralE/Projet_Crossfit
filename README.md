# Projet Crossfit — Base de Données

## Présentation

Ce projet met en place la base de données d’un centre de Crossfit.  
Il comprend la structure SQL complète, des données d’exemple, ainsi que des **fonctions** et **procédures stockées** pour la gestion des utilisateurs, des activités et des séances.

---

## Arborescence du projet

```
Projet_Crossfit-Main/
│
├── projet_crossfit.sql
│
├── fonction/
│ ├── AfficherActivité_repetition_10.sql
│ ├── AfficherActivités_descri_vidéo.sql
│ ├── afficherHistoriqueUtilisateur.sql
│ ├── AfficherViste_Utilisateur.sql
│ ├── AjouterSeanceHistorique.sql
│ ├── caoch-utilisateur_date.sql
│ ├── creation_seance_avec_activite.sql
│ ├── fonction_afficheractiviter.sql
│ ├── fonction_nouvel_utilisateur.sql
│ │
│ └── procédure/
│ ├── 4.0 Connexion.sql
│ ├── 4.1 AjouterActivité.sql
│ ├── 4.2 MettreAJourActivité_desc_video.sql
│ └── 4.3 SupprimerActivité.sql
│
└── README.md
```

---

## Contenu principal

### 1. Base de données : `projet_crossfit.sql`

Ce fichier contient :

- La création de la base `projet_crossfit`
- La structure des tables principales :
  - `utilisateur`
  - `coach`
  - `activité`
  - `seance`
  - `planning`
  - `membership`
  - `historique_seance`
  - `check_in`
  - `coaching`
- Les **contraintes de clés étrangères** assurant l’intégrité des données
- Des **données d’exemple** pour les tables `activité`, `membership`, `seance` et `utilisateur`

---

## Fonctions SQL (`/fonction`)

| Fichier | Description |
|----------|-------------|
| **AfficherActivité_repetition_10.sql** | Affiche les activités comportant 10 répétitions ou plus. |
| **AfficherActivités_descri_vidéo.sql** | Retourne la description et le lien vidéo de chaque activité. |
| **afficherHistoriqueUtilisateur.sql** | Permet de consulter l’historique des séances d’un utilisateur donné. |
| **AfficherViste_Utilisateur.sql** | Liste les visites (check-in) d’un utilisateur. |
| **AjouterSeanceHistorique.sql** | Ajoute une séance terminée à l’historique d’un utilisateur. |
| **caoch-utilisateur_date.sql** | Affiche les utilisateurs associés à un coach selon la date du coaching. |
| **creation_seance_avec_activite.sql** | Crée une séance en y associant plusieurs activités. |
| **fonction_afficheractiviter.sql** | Retourne la liste complète des activités disponibles. |
| **fonction_nouvel_utilisateur.sql** | Insère un nouvel utilisateur avec son type de membership. |

---

## Procédures SQL (`/fonction/procédure`)

| Fichier | Description |
|----------|-------------|
| **4.0 Connexion.sql** | Vérifie les identifiants d’un utilisateur pour la connexion. |
| **4.1 AjouterActivité.sql** | Ajoute une nouvelle activité avec description et lien vidéo. |
| **4.2 MettreAJourActivité_desc_video.sql** | Met à jour la description et le lien vidéo d’une activité existante. |
| **4.3 SupprimerActivité.sql** | Supprime une activité de la base de données. |

---

## Installation et exécution

### 1. Importer la base de données

1. Ouvrir **phpMyAdmin**
2. Créer une base vide nommée `projet_crossfit`
3. Importer le fichier `projet_crossfit.sql`

### 2. Créer les fonctions et procédures

1. Importer les fichiers `.sql` du dossier `fonction/` et `fonction/procédure/`
2. Vérifier leur création avec :
   ```sql
   SHOW FUNCTION STATUS WHERE Db = 'projet_crossfit';
   SHOW PROCEDURE STATUS WHERE Db = 'projet_crossfit';

### 3. Exemples d’utilisation

-- Lister toutes les activités
SELECT * FROM afficheractiviter();

-- Ajouter une nouvelle activité
CALL AjouterActivité('Burpees 2.0', 'Variante avancée', 'https://www.example.com/newburpees');

### Auteurs

Projet réalisé dans le cadre d’un atelier de conception de base de données pour un centre de Crossfit.
Objectif : automatiser la gestion des activités, du suivi des utilisateurs, de la planification des séances et de l’historique des entraînements.
