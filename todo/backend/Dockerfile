# syntax=docker/dockerfile:1
# To-do-API – drei Build-Ziele (Kapitel 10.3, 10.5, 22.4):
#   api          ASP.NET-Core-Runtime (Ubuntu), Standard
#   api-minimal  gleiche Anwendung auf Ubuntu Chiseled (ohne Shell, für kubectl debug)
#   migration    EF-Core-Migrations-Bundle, läuft einmal und beendet sich
# Bauen:  docker build --target api -t todo-api:1.0.0 .
#         docker build --target migration -t todo-migration:1.0.0 .

# ---- Gemeinsame Build-Stufe (läuft auf der Plattform des Build-Rechners) ----
FROM --platform=$BUILDPLATFORM mcr.microsoft.com/dotnet/sdk:10.0 AS build
ARG TARGETARCH
ARG VERSION=1.0.0
WORKDIR /src
# Docker nennt amd64, .NET erwartet x64 – portable Umsetzung (dash kennt ${VAR/alt/neu} nicht)
RUN case "$TARGETARCH" in amd64) echo x64 ;; *) echo "$TARGETARCH" ;; esac > /tmp/arch

COPY dotnet-tools.json ./
RUN dotnet tool restore
COPY Todo.Api/Todo.Api.csproj Todo.Api/packages.lock.json Todo.Api/
RUN dotnet restore Todo.Api --locked-mode -a "$(cat /tmp/arch)"
COPY . .

FROM build AS publish
RUN dotnet publish Todo.Api -c Release -a "$(cat /tmp/arch)" --no-restore \
    -p:Version="$VERSION" -o /app

FROM build AS bundle
RUN dotnet ef migrations bundle --project Todo.Api --self-contained \
    -r "linux-$(cat /tmp/arch)" -o /out/efbundle

# ---- Ziel: api ----
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS api
ARG VERSION=1.0.0
LABEL org.opencontainers.image.title="todo-api" org.opencontainers.image.version="$VERSION"
WORKDIR /app
COPY --from=publish /app .
USER $APP_UID
EXPOSE 8080
ENTRYPOINT ["dotnet", "Todo.Api.dll"]

# ---- Ziel: api-minimal (ohne Shell und Paketmanager) ----
FROM mcr.microsoft.com/dotnet/aspnet:10.0-noble-chiseled AS api-minimal
ARG VERSION=1.0.0
LABEL org.opencontainers.image.title="todo-api-minimal" org.opencontainers.image.version="$VERSION"
WORKDIR /app
COPY --from=publish /app .
USER $APP_UID
EXPOSE 8080
ENTRYPOINT ["dotnet", "Todo.Api.dll"]

# ---- Ziel: migration ----
FROM mcr.microsoft.com/dotnet/runtime-deps:10.0 AS migration
ARG VERSION=1.0.0
LABEL org.opencontainers.image.title="todo-migration" org.opencontainers.image.version="$VERSION"
WORKDIR /app
COPY --from=bundle /out/efbundle ./efbundle
COPY --from=publish /app/appsettings.json ./
USER $APP_UID
# Das Bundle liest die Verbindungszeichenfolge aus ConnectionStrings__Todo
ENTRYPOINT ["./efbundle"]
