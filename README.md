<img width="628" height="314" alt="Screenshot_20260617_153125" src="https://github.com/user-attachments/assets/02ff145f-b13d-4092-b189-29b18e22d80d" />


*This project has been created as part of the 42 curriculum by hmimouni.*

# Inception

## Description

Inception is a system administration project that consists of setting up a small infrastructure using Docker. The goal is to deploy a WordPress website served by Nginx over HTTPS, backed by a MariaDB database — each service running in its own dedicated container built from scratch using Debian.

### Design choices

**Virtual Machines vs Docker**
A Virtual Machine emulates an entire OS with its own kernel, which makes it heavy and slow to start. Docker containers share the host kernel and are isolated at the process level, making them much lighter, faster, and more portable. For this project, Docker is the right tool since we only need to isolate services, not full operating systems.

**Secrets vs Environment Variables**
Environment variables (`.env`) are convenient but are stored in plaintext and can be exposed via `docker inspect`. Docker Secrets store sensitive data in an encrypted tmpfs mount inside the container, only accessible to authorized services. For a production setup, Secrets are preferred. In this project we use `.env` files which must never be committed to Git.

**Docker Network vs Host Network**
With `network: host`, the container shares the host's network stack — no isolation, containers can access all host ports. A Docker bridge network (`inception`) creates an isolated virtual network where containers communicate by name, with no exposure to the host except explicitly mapped ports (443 here). This is more secure and is what the subject requires.

**Docker Volumes vs Bind Mounts**
Bind mounts link a host path directly to a container path — simple but tightly coupled to the host filesystem. Named volumes are managed by Docker and are more portable and explicit. The subject requires named volumes with data stored in `/home/hmimouni/data/`.

## Instructions

### Prerequisites
- Docker and Docker Compose installed
- `make` available
- Add to `/etc/hosts`: `127.0.0.1 hmimouni.42.fr`

### Installation & Launch
```bash
git clone <your-repo> inception
cd inception
make
```

### Stop
```bash
make down
```

### Full reset (removes all data)
```bash
make fclean
```

## Resources

- [Docker documentation](https://docs.docker.com/)
- [Docker Compose reference](https://docs.docker.com/compose/)
- [Nginx documentation](https://nginx.org/en/docs/)
- [PHP-FPM documentation](https://www.php.net/manual/en/install.fpm.php)
- [MariaDB documentation](https://mariadb.com/kb/en/)
- [WP-CLI documentation](https://wp-cli.org/)

### AI usage
Claude (Anthropic) was used to assist with: debugging Dockerfile and shell script errors, fixing PHP-FPM configuration directives, correcting nginx `try_files` for WordPress pretty URLs, and restructuring the project layout to match the subject requirements. All generated code was reviewed, tested, and understood before being included in the project.
