# Homelab Stack

Self-hosted production-adjacent infrastructure on Ubuntu Server 22.04, fully managed as code. Every component is defined in version-controlled files — no manual clicks, no undocumented state.

## Architecture
```
Internet → Traefik (80/443) → [proxy network]
                              ├── Grafana
                              ├── Prometheus
                              ├── Uptime Kuma
                              └── Portainer

[internal network]
├── Node Exporter → Prometheus
└── Watchtower (background auto-updates)
```

## Services

| Service | URL | Purpose | Auto-update |
|---------|-----|---------|-------------|
| Traefik | traefik.stan-homelab.duckdns.org | Reverse proxy + SSL | Manual |
| Grafana | grafana.stan-homelab.duckdns.org | Metrics dashboards | Yes |
| Prometheus | prometheus.stan-homelab.duckdns.org | Metrics storage | Yes |
| Uptime Kuma | uptime.stan-homelab.duckdns.org | Uptime monitoring | Yes |
| Portainer | portainer.stan-homelab.duckdns.org | Docker management UI | Manual |

## Quick Start
```bash
git clone git@github.com:overthinkinglord/homelab-stack.git
cd homelab-stack
cp .env.example .env
# Edit .env with your values
make up
```

## Management
```bash
make up      # Start entire stack
make down    # Stop all services
make status  # Show running containers
make backup  # Trigger manual backup
```

## Backup & Restore

Backups run automatically at 02:00 daily via cron.
Archives stored in `/opt/backups/YYYY-MM-DD/`.
Retention: 14 days.

To restore a volume:
```bash
docker run --rm \
  -v VOLUME_NAME:/data \
  -v /opt/backups/DATE:/backup \
  alpine tar xzf /backup/VOLUME_NAME.tar.gz -C /data
```

## Design Decisions

See [docs/DECISIONS.md](docs/DECISIONS.md)

## Troubleshooting

See [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md)

---
*Stanislav Shtelmakh — Linux Homelab Stack — 2026*
