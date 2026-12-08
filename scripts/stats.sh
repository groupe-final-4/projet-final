#!/bin/bash

# Arrête le script si une commande échoue
set -e

# Récupère les journaux du conteneur site
LOGS=$(docker logs site 2>/dev/null) || {
    echo "Erreur : le conteneur site est introuvable."
    exit 1
}

# Extrait les requêtes HTTP des journaux
REQUESTS=$(printf '%s\n' "$LOGS" | grep -E '"(GET|POST|HEAD|PUT|DELETE|OPTIONS) ' || true)

# Vérifie qu'il existe des visites
if [ -z "$REQUESTS" ]; then
    echo "Information : le conteneur fonctionne, mais aucune requête HTTP n'a encore été détectée."
    exit 1
fi

# Compte le nombre total de requêtes
TOTAL=$(printf '%s\n' "$REQUESTS" | wc -l)

# Compte les erreurs 404
ERRORS=$(printf '%s\n' "$REQUESTS" | grep -c '" 404 ' || true)

# Recherche l'adresse IP la plus active
TOP_IP=$(printf '%s\n' "$REQUESTS" | cut -d' ' -f1 | sort | uniq -c | sort -rn | head -n 1 | awk '{print $2}')

# Recherche la page la plus demandée
TOP_PAGE=$(printf '%s\n' "$REQUESTS" | cut -d' ' -f7 | sort | uniq -c | sort -rn | head -n 1 | awk '{print $2}')
# Affiche le nombre total de requêtes
echo "Requêtes : $TOTAL"

# Affiche le nombre d'erreurs 404
echo "Erreurs 404 : $ERRORS"

# Affiche l'adresse IP la plus active
echo "IP la plus active : $TOP_IP"

# Affiche la page la plus demandée
echo "Page la plus demandée : $TOP_PAGE"
