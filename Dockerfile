# ---- Build stage ----
FROM node:20.19-alpine AS builder
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm install --no-audit --no-fund
COPY . .
RUN npm run build

# ---- Runtime stage ----
FROM node:20.19-alpine
WORKDIR /app
ENV NODE_ENV=production
COPY package.json package-lock.json ./
RUN npm install --omit=dev --no-audit --no-fund
COPY --from=builder /app/dist ./dist

EXPOSE 4000
CMD ["node", "dist/code-a-cuisine/server/server.mjs"]
