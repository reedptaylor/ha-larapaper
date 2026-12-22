#!/bin/sh
# Runs after 50-laravel-automations.sh, whose artisan commands run as root and leave
# cache files that PHP-FPM (www-data) can't write to.
set -e

chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache

exit 0
