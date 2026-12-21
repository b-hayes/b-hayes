#!/usr/bin/env bash
set -euo pipefail

if [ -f composer.json ]; then
  composer install --no-interaction --optimize-autoloader
fi

exec apache2-foreground
