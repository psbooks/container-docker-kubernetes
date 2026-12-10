# syntax=docker/dockerfile:1
# To-do-Frontend – zwei Build-Ziele:
#   dev       Vite-Entwicklungsserver (Kapitel 11.1, compose.override.yaml)
#   laufzeit  statische Dateien mit Nginx (Nicht-Root, Port 8080) – Standardziel
# Bauen:  docker build -t todo-frontend:1.0.0 .

# ---- Abhängigkeiten (Lockfile, Kapitel 6.9) ----
FROM node:24-alpine AS abhaengigkeiten
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci

# ---- Entwicklung ----
FROM abhaengigkeiten AS dev
COPY . .
# Vite schreibt einen Zwischenspeicher nach node_modules/.vite – der Benutzer node braucht Schreibrechte
RUN chown -R node:node /app
USER node
EXPOSE 5173
CMD ["npm", "run", "dev"]

# ---- Bauen ----
FROM abhaengigkeiten AS build
COPY . .
RUN npm run build

# ---- Laufzeit ----
FROM nginx/nginx-unprivileged:1.30-alpine AS laufzeit
# Sicherheitskorrekturen der Alpine-Pakete einspielen, die nach dem Basis-Image erschienen sind (Kapitel 10.6, 23.2)
USER root
RUN apk upgrade --no-cache
USER 101
ARG VERSION=1.0.0
LABEL org.opencontainers.image.title="todo-frontend" org.opencontainers.image.version="$VERSION"
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 8080
