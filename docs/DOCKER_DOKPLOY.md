# Docker and Dokploy deployment

This repository includes a PHP 8.4 Apache container. The recommended Dokploy
setup uses a separate Dokploy-managed MySQL or MariaDB database service.

## Dokploy setup

Create a **Database → MySQL** service (MariaDB is also compatible) in the same
Dokploy project/environment as the application. Keep the database private and
use its **Internal Host** and port; do not configure an external database port
unless you need remote database administration.

Then create a **Docker Compose** service in Dokploy with:

- Repository: your fork
- Branch: `deploy`
- Compose file: `docker-compose.yml`
- Auto Deploy: disabled

Add `TZ=UTC` to the Compose service environment if needed. Configure your
Dokploy domain to target the `app` service on container port `80`.

## First installation

After the stack is running, open the assigned domain. In the Profess0rPay
installer use:

```text
Database host: the MySQL service's Internal Host from Dokploy
Database port: 3306
Database name: the database name configured in the MySQL service
Database user: the database user configured in the MySQL service
Database password: the database password configured in the MySQL service
```

The runtime volume preserves `pp-config.php` and the installer lock, and the
media volume preserves uploaded files. Dokploy manages persistence and backups
for the separate database service.

## Manual update workflow

Keep Dokploy pointed at `deploy` with auto-deploy disabled. Sync upstream into
your fork's `main`, test it, then promote it deliberately:

```bash
git switch main
git fetch upstream
git merge upstream/main
git push origin main

git switch deploy
git merge main
git push origin deploy
```

Then click **Deploy/Redeploy** in Dokploy when you are ready.
