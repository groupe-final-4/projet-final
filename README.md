# Projet final — Déploiement d'un site web avec GitHub, Linux et Docker

## 1. Présentation du projet

Ce projet consiste à déployer un site web en utilisant GitHub, Linux et Docker.

L'objectif est de mettre en pratique les notions étudiées pendant le cours : la gestion de versions avec Git, le travail collaboratif, l'utilisation de scripts Bash et la conteneurisation avec Docker.

Le projet permet notamment d'automatiser le déploiement du site et de consulter les statistiques des requêtes reçues par le serveur web.

## 2. Technologies utilisées

- **HTML / CSS** : création du site web.
- **Git et GitHub** : gestion du code source et collaboration.
- **Linux** : environnement de travail.
- **Bash** : automatisation des tâches.
- **Docker** : création et exécution du conteneur.
- **Apache** : serveur web utilisé dans le conteneur.

## 3. Structure du projet

Voici l'organisation des principaux fichiers et dossiers :

- `site/` : contient les fichiers du site web.
- `scripts/deploy.sh` : automatise le déploiement du site.
- `scripts/stats.sh` : analyse les journaux du serveur et affiche les statistiques.
- `Dockerfile` : décrit la construction de l'image Docker.
- `.dockerignore` : indique les fichiers à exclure lors de la construction de l'image.
- `README.md` : présente le projet et explique son utilisation.

## 4. Installation et configuration

### Prérequis

Avant de commencer, il faut disposer de :

- Git.
- Docker.
- Un environnement Linux.

### Récupération du projet

Cloner le dépôt GitHub :

```bash
git clone https://github.com/groupe-final-4/projet-final.git
```

Accéder au dossier du projet :

```bash
cd projet-final
```

### Configuration du domaine local

Le projet utilise un domaine local se terminant par `.test`.

Configurer le domaine local conformément à l'environnement utilisé afin qu'il pointe vers l'adresse locale `127.0.0.1`.

## 5. Déploiement du site

Le déploiement est automatisé grâce au script `deploy.sh`.

Pour lancer le déploiement :

```bash
./scripts/deploy.sh
```

Ce script permet de :

1. Récupérer les dernières modifications du dépôt.
2. Construire l'image Docker.
3. Arrêter et supprimer l'ancien conteneur s'il existe.
4. Lancer un nouveau conteneur nommé `site`.
5. Vérifier que le site répond correctement.

Le site est accessible sur le port **8081**.

## 6. Statistiques du site

Le script `stats.sh` permet d'analyser les journaux du conteneur Docker.

Pour afficher les statistiques :

```bash
./scripts/stats.sh
```

Il affiche notamment 
- Le nombre total de requêtes.
- Le nombre d'erreurs 404.
- L'adresse IP la plus active.
- La page la plus demandée.
## 7. Captures d'écran

### Déploiement du site

![Déploiement réussi](deploiement.png)

### Statistiques du site

![Statistiques](statistiques.png)

### Test du domaine local

![Test du site](test-site.png)
