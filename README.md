# Blue-Green Deployment with Docker Compose

This project implements a simple Blue-Green deployment strategy using Docker Compose and Nginx as a reverse proxy. Two versions of an application (`blue` and `green`) run simultaneously, and traffic is routed to the active version using Nginx. Failover testing is also included using the built-in chaos endpoint.

---

## ✅ Requirements
- Docker installed
- Docker Compose installed

Both application images are pulled from Docker Hub:
yimikaade/wonderful:devops-stage-two


---

## ⚙️ Environment Configuration

Copy `.env.example` to `.env` before running:
cp .env.example .env


Set the active version inside `.env`:
ACTIVE_POOL=blue


You can switch this value to `green` later for traffic switch.
---
## 🚀 Start Services
```bash
docker compose up -d


Verify running version:
curl -i http://localhost:8080/version


Failover Test
Break the Blue application intentionally using the chaos service:
curl -X POST "http://localhost:8081/chaos/start?mode=error"


Check Nginx failover:
curl -i http://localhost:8080/version

You should now see:
X-App-Pool: green


Restore Blue:
curl -X POST "http://localhost:8081/chaos/stop"

Switch Blue/Green Deployment
Edit .env and change:
ACTIVE_POOL=green


Reload Nginx:
docker compose restart nginx



Application Endpoints
Endpoint	Description
/version	Returns version with headers
/healthz	Liveness check
/chaos/start	Simulate failure
/chaos/stop	Stop failure


Stop Everything
docker compose down

Notes
Nginx configuration for upstream switching is in nginx.conf
.env.example is provided for environment setup
Supports manual blue-green switching via .env