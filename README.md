# PHP 8.5 + SQL Server extensions image

A small custom base image built on `serversideup/php:8.5-fpm-nginx` with SQL Server, PostgreSQL, ZIP, internationalization (intl), and other common PHP extensions preinstalled. The container includes Nginx, PHP-FPM and Composer.

## Publish to GitHub Container Registry

1. Create a separate GitHub repository named `php85-sqlsrv-image` and put the
   contents of this directory at the repository root. This repository contains
   only the reusable PHP base image; it is independent of any Laravel project.
2. Ensure GitHub Actions is enabled. The included workflow publishes the image
   on pushes to `main` and on version tags.
3. In the repository's **Packages** settings, change the package visibility to
   **Public** if the production server should pull it without authentication.

The published image will be available as (the new 8.5-intl tag is published after merging this update):

```text
ghcr.io/abotalebie/serversideup-php-8.5-fpm-nginx-sqlsrv-image:8.5-intl
```

## Use from another project

Use the published image in any Dockerfile that needs PHP 8.5 with SQL Server
support:

```text
FROM ghcr.io/abotalebie/serversideup-php-8.5-fpm-nginx-sqlsrv-image:8.5-intl
```

The shared image provides the runtime and PHP extensions. PHP extensions are built and verified once in the base image CI, not in each consuming project. Local builds use Arvan by default; GitHub-hosted CI uses the upstream registry. Each consuming project can
install its own dependencies and add its own application files and configuration.

The image uses non-root `www-data`, HTTP port 8080, and `/var/www/html/public` as its Laravel webroot. Do not store application secrets or data in this image. For repeatable deployments, pin a published `sha-<commit>` tag or digest instead of a floating tag.
