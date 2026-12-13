FROM node:22-bookworm-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends iputils-ping netcat-openbsd && rm -rf /var/lib/apt/lists/*
COPY package.json package-lock.json* ./
# Docker Desktop's HTTPS proxy uses a host certificate that is not available in
# this Linux image. Limit the TLS workaround to dependency installation only.
RUN npm ci --omit=dev --no-audit --no-fund --strict-ssl=false
COPY . .
ENV PORT=3000
EXPOSE 3000
CMD ["node", "server.js"]
