.PHONY: up down logs backup status

up:
	cd traefik && docker compose up -d
	cd monitoring && docker compose up -d
	cd watchtower && docker compose up -d
	cd portainer && docker compose up -d

down:
	cd traefik && docker compose down
	cd monitoring && docker compose down
	cd watchtower && docker compose down
	cd portainer && docker compose down

logs:
	docker compose -f traefik/docker-compose.yml logs -f

backup:
	bash scripts/backup.sh

status:
	docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
