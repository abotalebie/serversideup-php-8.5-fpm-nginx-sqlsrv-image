ARG PHP_UPSTREAM_IMAGE=docker.arvancloud.ir/serversideup/php:8.5-fpm-nginx
FROM ${PHP_UPSTREAM_IMAGE}

USER root

# Keep SQL Server support and include the common PostgreSQL/Unicode requirements.
RUN install-php-extensions ftp gd sqlsrv pdo_sqlsrv bcmath zip mbstring curl xml intl pdo_pgsql

USER www-data
