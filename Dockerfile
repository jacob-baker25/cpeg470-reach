FROM node:22-bookworm-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends iputils-ping netcat-openbsd && rm -rf /var/lib/apt/lists/*
COPY package.json package-lock.json* ./
ARG NPM_STRICT_SSL=true
RUN npm ci --omit=dev --no-audit --no-fund --strict-ssl=$NPM_STRICT_SSL
COPY . .
ENV PORT=3000
EXPOSE 3000
CMD ["node", "server.js"]
