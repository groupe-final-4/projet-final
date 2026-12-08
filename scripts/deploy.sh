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
