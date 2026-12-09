# PlayBalance — MVP (tickets T1 à T9)

Application web pour suivre son temps de jeu vidéo : sessions, objectifs et tableau de bord.
Écrite en **PHP, HTML, CSS et JavaScript natifs** (sans framework, sans compilation),
avec une base **MySQL**. Hébergement : **PlanetHoster**.

Le plan des données est dans [`data-model.md`](./data-model.md).

> **Version de test : pas de connexion.** Le site utilise un seul « Joueur test », créé automatiquement
> à la première visite. Toute personne qui ouvre le site voit et modifie les mêmes données.
> Les tableaux `utilisateurs` et `profils` sont gardés pour remettre les comptes plus tard.

## Les fichiers

```
playbalance/
├── index.php              → renvoie vers le tableau de bord
├── tableau-de-bord.php    → temps de la semaine, objectif, jeux, habitudes
├── sessions.php           → liste + recherche + suppression
├── session.php            → ajouter (session.php) ou modifier (session.php?id=…) une session
├── objectifs.php
├── profil.php
├── assets/
│   ├── style.css          → toute l'apparence du site
│   └── app.js             → filtre des jeux par plateforme, formulaire d'objectif
├── inc/                   → code interne (inaccessible depuis le navigateur grâce à .htaccess)
│   ├── init.php           → chargé par toutes les pages : joueur de test, sécurité, outils
│   ├── config.exemple.php → modèle à copier en config.php (accès à la base)
│   ├── db.php             → connexion MySQL
│   ├── donnees.php        → TOUTES les requêtes SQL, toujours filtrées sur le joueur
│   ├── temps.php          → dates, heures, fuseaux horaires
│   ├── analyse.php        → calculs du tableau de bord
│   ├── objectifs.php      → descriptions des objectifs
│   └── vue.php            → en-tête, menu, messages communs à toutes les pages
├── base-de-donnees/
│   ├── 01_tableaux.sql    → crée les 12 tableaux
│   └── 02_catalogue.sql   → 6 plateformes, 20 jeux
├── data-model.md
└── README.md
```

**Comment se lit une page** : en haut, du PHP qui charge le joueur et traite le formulaire envoyé ;
en dessous, du HTML normal où `<?= e($variable) ?>` affiche une valeur (`e()` la rend inoffensive).

## Sécurité, en bref

- **Prêt pour plusieurs joueurs** : chaque requête de `inc/donnees.php` contient déjà `WHERE profil_id = ?`. Remettre la connexion ne demandera pas de réécrire les requêtes.
- **Injections SQL** : impossibles, toutes les requêtes utilisent des `?` (requêtes préparées).
- **Formulaires** : chaque formulaire porte un code secret (protection CSRF).
- **Affichage** : tout texte venant d'un joueur passe par `e()` avant d'être affiché.
- **`inc/` et `base-de-donnees/`** : bloqués pour les visiteurs par un fichier `.htaccess`.

## 1. Travailler sur ton ordinateur

1. Installe **Laragon** (Windows) ou **MAMP** (Mac) : ça fournit PHP, MySQL et phpMyAdmin.
2. Mets le dossier `playbalance` dans le dossier web :
   - Laragon : `C:\laragon\www\playbalance`
   - MAMP : `/Applications/MAMP/htdocs/playbalance`
3. Démarre Laragon / MAMP, ouvre **phpMyAdmin**, crée une base `playbalance`, puis onglet **Importer** :
   `base-de-donnees/01_tableaux.sql`, puis `base-de-donnees/02_catalogue.sql`.
4. Copie `inc/config.exemple.php` en **`inc/config.php`** et vérifie les accès
   (Laragon : utilisateur `root`, mot de passe vide ; MAMP : `root` / `root`, port `8889`).
5. Ouvre dans ton navigateur :
   - Laragon : http://localhost/playbalance/ (ou http://playbalance.test)
   - MAMP : http://localhost:8888/playbalance/
6. Ouvre le dossier dans **VS Code** pour modifier les fichiers. Enregistre, recharge la page : c'est à jour.

## 2. Mettre en ligne sur PlanetHoster

1. **Base de données** — panneau N0C → **Bases de données → MySQL** : crée une base et un utilisateur
   (avec tous les droits sur la base). Note les noms exacts : PlanetHoster ajoute souvent ton nom de compte
   devant (ex. `moncompte_playbalance`). Dans **phpMyAdmin**, importe les deux fichiers SQL comme en local.
2. **Envoi des fichiers** — N0C → **Gestionnaire de fichiers** → `public_html` : envoie tout le contenu
   du dossier `playbalance` (en .zip puis clic droit → **Extraire** : c'est plus rapide).
   `index.php` doit être directement dans `public_html`.
3. **Configuration** — dans `public_html/inc/`, copie `config.exemple.php` en `config.php`
   et mets-y les accès de l'étape 1, avec `'db_hote' => 'localhost'`.
4. **https** — active le certificat SSL gratuit de ton domaine dans N0C.
   Sans connexion, n'importe qui connaissant l'adresse peut modifier les données : pour limiter l'accès aux testeurs,
   protège le dossier par mot de passe dans N0C (« Protection de répertoire ») si l'option est proposée.
5. **Vérifie la protection** — ouvre `https://ton-domaine.fr/inc/config.php` : tu dois voir une erreur **403 (Interdit)**.

Version de PHP : **8.1 ou plus récente** (réglable dans N0C → Langages → PHP).

### Mettre à jour le site

Renvoie seulement les fichiers modifiés dans `public_html` (sans écraser `inc/config.php`).

## 3. Vérifier chaque ticket dans le navigateur

- **T1** : dans phpMyAdmin, 12 tableaux ; 20 lignes dans `jeux`.
- **T2 / T3 / T5** (comptes, consentement, isolement entre joueurs) : mis de côté dans cette version de test.
- **Profil** : change le pseudo et le fuseau horaire ; le nouveau pseudo s'affiche en haut.
- **T4** : ajoute « Fortnite, hier 21 h, 1 h 10 », modifie-la en 1 h 30, supprime-la. Deux sessions à la même heure → avertissement orange.
- **T6** : en choisissant « Nintendo Switch », seuls les jeux Switch sont proposés.
- **T7** : crée « 5 h max par semaine », mets-le en pause, réactive-le, supprime-le.
- **T8** : sur Sessions, tape « fort » et choisis « Ce mois-ci ».
- **T9** : le tableau de bord affiche le temps de la semaine, l'objectif, le top 3, le moment préféré et le jour à risque.

## Si une page affiche une erreur

- « Configuration manquante » → `inc/config.php` n'existe pas.
- Page blanche ou erreur 500 → N0C → journaux d'erreurs (error log) : envoie-moi les dernières lignes.
- « Formulaire expiré » → la page était ouverte depuis trop longtemps : recharge-la.

## Pas encore fait

Comptes et connexion (à remettre avant les vrais testeurs), T10 Steam, T11 conseils IA, T12 rappels, T13 autres plateformes.
