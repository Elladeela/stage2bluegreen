
---

### ✅ DECISION.md (Optional but Good for CICD)

```markdown
# Deployment Decisions

- Followed blue/green failover model using Nginx upstreams.
- Used `backup` directive for green standby service.
- Used `proxy_next_upstream error timeout http_500 http_502 http_503 http_504` to allow retries.
- Used environment substitution to allow ACTIVE_POOL switch via `.env`.
- Kept failover time < 2 seconds using tight proxy timeouts.
