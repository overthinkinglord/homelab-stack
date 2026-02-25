# Troubleshooting Log

## 1. Traefik — Docker API version mismatch

**Problem:** Traefik container kept restarting  
**Symptom:** `client version 1.24 is too old. Minimum supported API version is 1.44`  
**Fix:** Changed image from `traefik:v3.0` to `traefik:latest` and added `DOCKER_API_VERSION=1.44` environment variable  
**Lesson:** Always use latest stable image, not pinned old versions

---

## 2. Traefik — Gateway Timeout for monitoring services

**Problem:** Grafana, Prometheus, Uptime Kuma returned Gateway Timeout  
**Symptom:** `Gateway Timeout` in browser  
**Investigation:** `docker exec traefik wget -qO- http://grafana:3000` worked — Traefik could reach container directly  
**Root Cause:** Traefik didn't know which Docker network to use when containers were connected to multiple networks  
**Fix:** Added `network: proxy` to providers.docker in traefik.yml  
**Lesson:** When containers are on multiple networks, always specify which network Traefik should use

---

## 3. SSL certificates — DNS challenge failure for subdomains

**Problem:** Let's Encrypt could not issue certificates for subdomains  
**Symptom:** `propagation: time limit exceeded` in Traefik logs  
**Root Cause:** DuckDNS free plan has limitations with DNS challenge for subdomains  
**Fix:** Used `tls=true` without certresolver for internal services — self-signed cert acceptable for homelab  
**Lesson:** DuckDNS DNS challenge only works reliably for the root domain, not subdomains

---

## 4. SSH access from MacBook via NAT

**Problem:** MacBook could not reach VM directly over NAT  
**Fix:** Configured VMware NAT port forwarding: Windows port 2222 → VM port 22  
**Lesson:** NAT networking isolates VM from other devices — port forwarding or Bridged mode required for external access

---

## 5. Static IP — YAML indentation error

**Problem:** `sudo netplan apply` failed with YAML error  
**Symptom:** `invalid YAML inconsistent indentation`  
**Fix:** YAML requires exactly 2 spaces per indent level — tabs are not allowed  
**Lesson:** Always validate YAML indentation carefully — use spaces, never tabs
