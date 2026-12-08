#!/bin/bash

# Arrete le script si une commande echoue
set -e

echo "Debut du deploiement"

echo "Recuperation de la derniere version du projet..."
git pull origin main

echo "Construction de l'image Docker projet-final..."
docker build -t projet-final .

echo "Arret de l'ancien conteneur site (s'il existe)..."
docker stop site 2>/dev/null || true
docker rm site 2>/dev/null || true

echo "Lancement du nouveau conteneur site sur le port 8081..."
docker run -d --name site -p 8081:80 projet-final

echo "Verification du deploiement..."
sleep 2
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:8081 || true)

if [ "$HTTP_CODE" = "200" ]; then
  echo "Deploiement reussi : le site repond sur http://localhost:8081 (HTTP $HTTP_CODE)"
  exit 0
else
  echo "Erreur : le site ne repond pas correctement (HTTP $HTTP_CODE)" >&2
  exit 1
fi
