FROM serversideup/php:8.5-fpm-nginx

USER root

RUN install-php-extensions ftp gd sqlsrv pdo_sqlsrv bcmath zip mbstring curl xml

USER www-data
