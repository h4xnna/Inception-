# Developer Documentation — Inception

## Prerequisites

- Docker Engine (>= 24)
- Docker Compose plugin
- `make`
- A Linux VM (required by the subject)

## Environment setup from scratch

**1. Clone the repository:**
```bash
git clone <your-repo> inception
cd inception
```

**2. Create the `.env` file** (not in the repo — create it manually):
```bash
cp srcs/.env.example srcs/.env   # if example exists, otherwise create it
nano srcs/.env
```

Required variables:
```
MYSQL_ROOT_PASSWORD=
MYSQL_DATABASE=wordpress
MYSQL_USER=
MYSQL_PASSWORD=
DOMAIN_NAME=hmimouni.42.fr
WP_ADMIN_USER=          # must NOT contain "admin"
WP_ADMIN_PASSWORD=
WP_ADMIN_EMAIL=
WP_USER=
WP_USER_EMAIL=
WP_USER_PASSWORD=
```

**3. Add domain to hosts:**
```bash
echo "127.0.0.1 hmimouni.42.fr" | sudo tee -a /etc/hosts
```

## Build and launch

```bash
make        # creates data dirs, builds images, starts containers in background
make down   # stops and removes containers
make re     # full rebuild
make fclean # stops, removes images and all data
```

Internally, `make` runs:
```bash
mkdir -p /home/hanna/data/mariadb /home/hanna/data/wordpress
docker compose -f srcs/docker-compose.yml up --build -d
```

## Useful commands

```bash
# View running containers
docker ps

# Follow logs
docker logs -f mariadb
docker logs -f wordpress
docker logs -f nginx

# Enter a container
docker exec -it mariadb bash
docker exec -it wordpress bash

# Check volumes
docker volume ls
docker volume inspect inception_mariadb

# Rebuild a single service
docker compose -f srcs/docker-compose.yml up --build wordpress
```

## Data persistence

Data is stored on the host machine at:
| Path | Content |
|------|---------|
| `/home/hanna/data/mariadb/` | MariaDB database files |
| `/home/hanna/data/wordpress/` | WordPress files (themes, plugins, uploads) |

These directories are mounted as named volumes. Data survives `docker compose down` and is only deleted with `make fclean`.

## Project structure

```
inception/
├── Makefile
├── README.md
├── USER_DOC.md
├── DEV_DOC.md
├── .gitignore
└── srcs/
    ├── docker-compose.yml
    ├── .env                  ← NOT in Git
    └── requirements/
        ├── mariadb/
        │   ├── Dockerfile
        │   ├── conf/50-server.cnf
        │   └── tools/script.sh
        ├── wordpress/
        │   ├── Dockerfile
        │   ├── conf/www.conf
        │   └── tools/auto_config.sh
        └── nginx/
            ├── Dockerfile
            └── conf/nginx.conf
```
