# GITHUB-GTAHUB-REPOSITORY-MANAGER

**GITHUB Repository Manager** est un ensemble d'outils permettant de gérer plus facilement les dépôts Git à l'aide de scripts automatisés.

L'objectif est de simplifier les opérations courantes sur les dépôts distants et locaux, sans avoir à utiliser manuellement les commandes Git.

Cet outil permet de gérer aussi bien les dépôts **GitHub** que les dépôts du projet **GTA**, avec la possibilité de travailler sur un seul dépôt ou de synchroniser les deux dépôts simultanément.

## Fonctionnalités

- **Uploader un dépôt** : envoyer les fichiers locaux vers un dépôt distant.
- **Ajouter des fichiers** : intégrer de nouveaux fichiers au dépôt.
- **Modifier un dépôt** : envoyer les modifications locales vers le dépôt distant.
- **Supprimer des fichiers** : retirer des fichiers du dépôt distant.
- **Supprimer tout le contenu distant** : nettoyer le dépôt tout en conservant les fichiers locaux.
- **Récupérer les modifications** : synchroniser les fichiers locaux avec les dernières modifications du dépôt distant.
- **Télécharger un dépôt** : récupérer les fichiers depuis le dépôt distant.
- **Ajouter un dépôt** : choisir le dépôt GitHub ou GTA que l'on souhaite ajouter et gérer.
- **Synchroniser deux dépôts en même temps** : envoyer et synchroniser les modifications entre le dépôt GitHub et le dépôt GTA, afin de conserver les deux dépôts à jour.

## ⚠️ Important : bien nommer le fichier `.gitignore`

Lors de la préparation ou de l'ajout de fichiers dans un dépôt, il est important de respecter le nom exact du fichier `.gitignore`.

**Attention : il faut obligatoirement mettre un point `.` devant `gitignore`.**

Le nom correct est :

```text
.gitignore
```

Le nom incorrect est :

```text
gitignore
```

Ce point est indispensable : il permet à Git de reconnaître le fichier comme un fichier de configuration destiné à ignorer certains fichiers et dossiers.

Sans ce point, Git ne reconnaîtra pas le fichier comme un `.gitignore` et les règles d'exclusion ne seront pas appliquées correctement.

Cette consigne concerne **les deux dépôts : GitHub et GTA**.

## Choisir son mode de gestion

Vous avez maintenant deux possibilités :

### 1. Ajouter un seul dépôt

Vous pouvez choisir d'ajouter et de gérer uniquement le dépôt GitHub ou uniquement le dépôt GTA.

Cela permet d'effectuer les opérations habituelles sur un seul dépôt, sans intervenir sur l'autre.

### 2. Synchroniser deux dépôts simultanément

Vous pouvez également choisir de synchroniser les deux dépôts en même temps :

- Le dépôt GitHub.
- Le dépôt GTA.

Cette option permet de centraliser les opérations et de synchroniser les deux dépôts sans devoir effectuer séparément les mêmes manipulations.

Vous pouvez ainsi choisir librement entre la gestion individuelle d'un dépôt et la synchronisation des deux dépôts.

## Outils disponibles

Le dépôt regroupe plusieurs scripts `.bat` permettant d'automatiser les différentes opérations Git.

Chaque outil est destiné à une opération précise afin de faciliter la gestion, la synchronisation et la maintenance des dépôts.

## Objectif

Centraliser les outils d'upload, de téléchargement, de synchronisation et de gestion des fichiers pour rendre l'utilisation des dépôts GitHub et GTA plus simple, rapide et accessible.

**Un seul endroit pour gérer ses dépôts GitHub et GTA, les ajouter individuellement ou les synchroniser ensemble plus facilement.**
