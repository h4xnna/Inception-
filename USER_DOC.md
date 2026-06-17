# User Documentation — Inception

## What services are provided

This stack provides a WordPress website with three services:
- **Nginx** — web server, only entrypoint via HTTPS port 443
- **WordPress + PHP-FPM** — the CMS application
- **MariaDB** — the database

## Start and stop the project

**Start:**
```bash
make
```

**Stop (keeps data):**
```bash
make down
```

**Full reset (deletes all data):**
```bash
make fclean && make
```

## Access the website and administration panel

Make sure `/etc/hosts` contains:
```
127.0.0.1 hmimouni.42.fr
```

| URL | Description |
|-----|-------------|
| `https://hmimouni.42.fr` | WordPress website |
| `https://hmimouni.42.fr/wp-admin` | Administration panel |

> Accept the browser security warning — the SSL certificate is self-signed, which is expected.

## Credentials

All credentials are stored in `srcs/.env` (never committed to Git).

| Role | Username | Password |
|------|----------|----------|
| WordPress admin | `hmimouni` | see `srcs/.env` → `WP_ADMIN_PASSWORD` |
| WordPress user | `user2` | see `srcs/.env` → `WP_USER_PASSWORD` |
| MariaDB user | `wpuser` | see `srcs/.env` → `MYSQL_PASSWORD` |
| MariaDB root | `root` | see `srcs/.env` → `MYSQL_ROOT_PASSWORD` |

## Check that services are running

```bash
# See all running containers
docker ps

# Check logs for a specific service
docker logs mariadb
docker logs wordpress
docker logs nginx
```

All three containers (`mariadb`, `wordpress`, `nginx`) should show status `Up`.
