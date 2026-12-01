FROM node:22.14.0-slim

WORKDIR /app

# Install runtime deps (mustache + wrangler)
COPY package*.json ./
RUN npm install --omit=dev

COPY . .

ENV IP=0.0.0.0 \
    PORT=8788 \
    PERSIST_TO=/data/wrangler-kv-store

VOLUME ["/data"]

EXPOSE 8788

CMD ["node", "./scripts/start.mjs"]
