#!/bin/sh
# Démarrage du conteneur : Apache écoute sur le port fourni par l'hébergeur,
# la configuration est mise en cache et les migrations sont appliquées avant d'ouvrir le trafic.
set -e
sed -ri "s/^Listen [0-9]+/Listen ${PORT}/" /etc/apache2/ports.conf
sed -ri "s/<VirtualHost \*:[0-9]+>/<VirtualHost *:${PORT}>/" /etc/apache2/sites-available/000-default.conf
php artisan config:cache
php artisan route:cache
php artisan view:cache
php artisan migrate --force
exec apache2-foreground
