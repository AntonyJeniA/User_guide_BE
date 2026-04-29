# Use a standard PHP Apache base image
FROM php:8.2-apache

# Set the working directory (standard Apache document root)
WORKDIR /var/www/html

# Install rsync and PHP extensions
RUN apt-get update && apt-get install -y \
    rsync \
    openssh-server \
    vsftpd \
    && docker-php-ext-install pdo pdo_mysql \
    && echo "ServerName localhost" >> /etc/apache2/apache2.conf \
    && rm -rf /var/lib/apt/lists/*

# Copy source into a temporary folder to be synced by launch.sh
COPY src/ /tmp_html/
COPY envs/env_01.build /tmp_html/.env

# Custom VSFTPD config
COPY src_dependencies/vsftpd.conf /vsftpd.conf

# Expose ports
EXPOSE 80 22 21 21391-21395

# Entrypoint script
COPY docker/launch.sh /launch.sh
RUN chmod +x /launch.sh
ENTRYPOINT ["/launch.sh"]