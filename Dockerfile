# Utilise l'image officielle PHP 8.4 avec Apache
FROM php:8.4-apache

# Copie le contenu du dossier site dans le répertoire web d'Apache
COPY site/ /var/www/html/

# Documente le port HTTP utilisé par Apache
EXPOSE 80
