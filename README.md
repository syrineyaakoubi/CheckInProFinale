# CheckIn Pro

**CheckIn Pro** est une application mobile développée en **Flutter** conçue pour faciliter le suivi et la gestion des présences des travailleurs de terrain. Elle permet l'authentification sécurisée des utilisateurs et un pointage géolocalisé en temps réel avec affichage automatique de la position (ville et pays).

---

## Fonctionnalités principales

- **Authentification sécurisée :** Connexion et inscription avec validation des champs (e-mail et mot de passe sécurisé avec affichage masqué).
- **Pointage géolocalisé :** Enregistrement des heures d'arrivée (Check-In) et de départ (Check-Out) basées sur la position GPS réelle de l'utilisateur.
- **Traduction des coordonnées :** Conversion automatique des coordonnées GPS (Latitude / Longitude) en un nom de lieu lisible (Ville, Pays) via l'API OpenStreetMap.
- **Gestion d'état métier :** Empêche les doubles pointages ou les erreurs de séquence (obligation de faire un Check-In avant un Check-Out).

---

## Stack Technique

- **Framework :** Flutter (Dart)
- **Packages principaux :**
  - `geolocator` : Pour la récupération des coordonnées GPS et la gestion des permissions de localisation.
  - `http` : Pour les requêtes de géocodage inverse (OpenStreetMap / Nominatim).
- **Environnement de développement :** VS Code / Android Studio

---

## Prérequis

Avant de lancer l'application, assure-toi d'avoir installé sur ta machine :
1. [Flutter SDK](https://docs.flutter.dev/get-started/install) (version récente)
2. Un éditeur de code comme **VS Code** ou **Android Studio**.
3. *(Si tu testes sur Windows Desktop)* : Active le **Mode Développeur** de Windows pour autoriser les liens symboliques (symlinks).

---

## Installation et Lancement

Suis ces étapes pour exécuter le projet en local :

1. **Cloner le dépôt GitHub :**
   ```bash
   git clone [https://github.com/bhiriyassine/Checkinpro.git](https://github.com/bhiriyassine/Checkinpro.git)
   cd Checkinpro
