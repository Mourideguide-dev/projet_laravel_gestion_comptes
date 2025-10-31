# Dockerfile
FROM php:8.2-cli

# Installer les dépendances système + PostgreSQL
RUN apt-get update && apt-get install -y \
    libpq-dev \
    unzip \
    git \
    curl \
    && docker-php-ext-install pdo pdo_pgsql

# Installer Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Définir le répertoire de travail
WORKDIR /var/www

# Copier le projet
COPY . .

# Installer les packages PHP
RUN composer install --no-dev --optimize-autoloader

# Exposer le port pour Laravel Serve
EXPOSE 8000

# Commande de démarrage Laravel
CMD ["php", "artisan", "serve", "--host=0.0.0.0", "--port=8000"]
