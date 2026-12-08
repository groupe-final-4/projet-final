 #!/bin/bash

# Arrete le script si une commande echoue
set -e
# Se place automatiquement à la racine du projet
cd "$(dirname "$0")/.."

# Récupère les dernières informations du dépôt distant
git fetch origin

echo "Debut du deploiement"

echo "Recuperation de la derniere version du projet..."

# Recupere la derniere version de la branche main
git pull origin main
echo "Construction de l'image Docker projet-final..."

# Construit l'image Docker
docker build -t projet-final .
# Affiche le message d'arret du conteneur
echo "Arret de l'ancien conteneur site (s'il existe)..."
# Arrete l'ancien conteneur s'il existe 
docker stop site 2>/dev/null || true
# Supprime l'ancien  conteneur  s'il existe
docker rm site 2>/dev/null || true
# Affiche le message de lancement
echo "Lancement du nouveau conteneur site sur le port 8081..."
# Lance le nouveau conteneur sur le port 8081
docker run -d --name site -p 8081:80 projet-final
# Affiche le début de la vérification
echo "Verification du deploiement..."

# Attend deux secondes
sleep 2

# Vérifie la réponse HTTP du site
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:8081 || true)

# Vérifie si le site répond avec le code 200
if [ "$HTTP_CODE" = "200" ]; then
    # Affiche le message de réussite
    echo "Deploiement reussi"
    exit 0
else
    # Affiche le message d'erreur
    echo "Erreur : le site ne repond pas correctement" >&2
    exit 1
fi
#Affiche le message de verification
echo "Verification du deploiement..."
#Attend deux secondes
sleep 2
# Recupere le code HTTP du site
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:8081 || true)

if [ "$HTTP_CODE" = "200" ]; then
  echo "Deploiement reussi : le site repond sur http://localhost:8081 (HTTP $HTTP_CODE)"
  exit 0
else
  echo "Erreur : le site ne repond pas correctement (HTTP $HTTP_CODE)" >&2
  exit 1
fi
