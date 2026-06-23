# node-df-no-expose 🔴

Single-stage Dockerfile with **no `EXPOSE`** line. The app listens on a
non-default port (**5050**); there is no `docker-compose.yml`, no `.env`, and no
numeric literal the regex can use beyond the `|| 5050` fallback.

## Expected on deploy
**With no `EXPOSE`, port inference drops to the next links in the chain
(compose → .env → source regex → AI fallback). None of these reliably point at
5050, so the inferred port will most likely default to 3000 — a mismatch with
the real port (5050) → routing/health-check hits the wrong port.**

This is the GAP to verify: how the chain behaves when the safest signal
(`EXPOSE`) is absent. Do not add `EXPOSE` — its absence is the test.

## Run
```bash
npm install
npm start     # listens on 5050
```
