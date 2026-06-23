FROM node:20-alpine

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --omit=dev

COPY . .

# Intentionally NO EXPOSE line — the port-inference chain must fall through to
# compose/.env/regex/AI. None of those point at 5050, so this verifies the
# fallthrough behavior (and likely a default-3000 mismatch). Do not add EXPOSE.
CMD ["node", "server.js"]
