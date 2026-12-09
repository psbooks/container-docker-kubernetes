# syntax=docker/dockerfile:1
# Projekt A – Endstand Kapitel 6 (Multi-Stage, Nicht-Root, Exec-Form, Lockfile, Multi-Plattform)
# Bauen:            docker build -t laufzeitinfo:1.0.0 .
# Andere Version:   docker build --build-arg VERSION=1.1.0 -t laufzeitinfo:1.1.0 .
# Multi-Plattform:  docker buildx build --platform linux/amd64,linux/arm64 -t <registry>/laufzeitinfo:1.0.0 --push .

# ---- Stufe 1: bauen (läuft immer auf der Plattform des Build-Rechners) ----
FROM --platform=$BUILDPLATFORM mcr.microsoft.com/dotnet/sdk:10.0 AS build
ARG TARGETARCH
ARG VERSION=1.0.0
WORKDIR /src

# Erst nur Projektdatei und Lockfile: Abhängigkeiten landen im Build-Cache (Kapitel 6.5)
COPY LaufzeitInfo.csproj packages.lock.json ./
# Docker nennt die Architektur amd64, .NET erwartet x64 (Kapitel 6.9).
# Portable Umsetzung mit case – /bin/sh im SDK-Image (dash) kennt ${VAR/alt/neu} nicht.
RUN case "$TARGETARCH" in amd64) ARCH=x64 ;; *) ARCH="$TARGETARCH" ;; esac && \
    echo "$ARCH" > /tmp/arch && \
    dotnet restore --locked-mode -a "$ARCH"

COPY . .
RUN dotnet publish -c Release -a "$(cat /tmp/arch)" --no-restore -p:Version="$VERSION" -o /app

# ---- Stufe 2: ausführen (Runtime-Image der Zielplattform) ----
FROM mcr.microsoft.com/dotnet/runtime:10.0 AS final
ARG VERSION=1.0.0
LABEL org.opencontainers.image.title="laufzeitinfo" \
      org.opencontainers.image.version="$VERSION" \
      org.opencontainers.image.description="Projekt A aus dem Buch: zeigt die Laufzeitumgebung an"
WORKDIR /app
COPY --from=build /app .
# Vorbereiteter Nicht-Root-Benutzer der .NET-Images (UID 1654)
USER $APP_UID
ENTRYPOINT ["dotnet", "LaufzeitInfo.dll"]
