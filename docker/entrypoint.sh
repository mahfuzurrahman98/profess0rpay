#!/bin/sh
set -eu

APP_ROOT=/var/www/html
RUNTIME_ROOT=/var/lib/profess0rpay

mkdir -p "$RUNTIME_ROOT"

# Keep installer-generated state outside the container image so redeployments
# do not lose the database configuration or the install lock.
if [ ! -e "$APP_ROOT/pp-config.php" ] && [ ! -L "$APP_ROOT/pp-config.php" ]; then
    ln -s "$RUNTIME_ROOT/pp-config.php" "$APP_ROOT/pp-config.php"
fi

if [ ! -e "$APP_ROOT/install/install.lock" ] && [ ! -L "$APP_ROOT/install/install.lock" ]; then
    ln -s "$RUNTIME_ROOT/install.lock" "$APP_ROOT/install/install.lock"
fi

# Let Apache follow its config link even in a sticky, writable document root.
chown -h www-data:www-data "$APP_ROOT/pp-config.php" "$APP_ROOT/install/install.lock"
chown -R www-data:www-data "$RUNTIME_ROOT" "$APP_ROOT/pp-media/storage"

exec "$@"
