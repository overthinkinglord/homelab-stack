# Architecture Decision Records

## 1. Traefik over Nginx Proxy Manager

**Choice:** Traefik  
**Why:** Traefik uses Docker labels for routing — adding a new service requires 3 lines in its compose file instead of a separate config file. Native Let's Encrypt integration. This mirrors modern production setups.  
**Alternative considered:** Nginx Proxy Manager — simpler UI but less automation-friendly

---

## 2. Opt-in Watchtower model

**Choice:** Only containers with `watchtower.enable=true` label get auto-updated  
**Why:** Traefik and Portainer are excluded because a misconfigured update on core infrastructure can take down the whole stack. These are updated manually after reviewing changelogs.  
**Alternative considered:** Update everything automatically — rejected due to risk of breaking core services

---

## 3. Proxy/internal network separation

**Choice:** Two Docker networks — `proxy` (external-facing) and `internal` (backend only)  
**Why:** Minimal exposure. Only containers that need to receive external traffic join the proxy network. Backend services like Node Exporter have no business being publicly accessible.  
**Alternative considered:** Single network — rejected because it exposes all containers to Traefik

---

## 4. Backup before Watchtower

**Choice:** Backup runs at 02:00, Watchtower at 03:00  
**Why:** If an auto-update breaks something, there is always a fresh backup from the same night to restore from.  
**Alternative considered:** Backup after update — rejected because a broken update could corrupt data before backup runs

---

## 5. Portainer excluded from auto-updates

**Choice:** Portainer updated manually only  
**Why:** Portainer is the management plane. If it breaks during auto-update, you lose visibility into what's running. Manual updates with changelog review is the safer approach.
