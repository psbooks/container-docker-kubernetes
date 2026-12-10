# Versionsmatrix (Anhang G.7, Kapitel 0.4)

Stand: November 2026. Getestet unter Linux Mint 22.3 (Ubuntu-Basis 24.04), Kernel 7.0.

| Bereich | Komponente | Version |
|---|---|---|
| Anwendungen | .NET SDK / Runtime, ASP.NET Core, EF Core | 10.0.404 / 10.0.15 |
| | PostgreSQL | 18 (getestet 18.7) |
| | Node.js (Build-Image) | `node:24-alpine` |
| | React, Vite | 19.3, 8.3 |
| | Nginx | `nginx/nginx-unprivileged:1.30-alpine` |
| | Tests | xunit.v3 4.0.3, Microsoft.Testing.Platform |
| Container | Docker Engine, Compose, Buildx | 29.10, 5.8, 0.39 |
| Kubernetes | kind | 0.33.0 |
| | Node-Image | `kindest/node:v1.37.0@sha256:a1ed56cfb0e7b93589bdf97c8cd566405a265939e3620fc4f5de89adff580ae5` |
| | kubectl | 1.37.2 |
| | kustomize (eigenständig) | 5.8.1 |
| | Helm | 4.3.2 |
| | Envoy Gateway (Chart `oci://docker.io/envoyproxy/gateway-helm`) | v1.10.0 (Proxy Envoy 1.40.2) |
| | Gateway-API-Ressourcen (mit dem Chart) | v1.6.1 |
| | cloud-provider-kind | 0.12.0 |
| | Metrics Server | 0.9.1 |
| Hilfs-Images | Beispiele | `alpine:3.24`, `nginx:1.30-alpine`, `python:3.14-alpine`, `registry:3`, `postgres:18` |
| Prüfwerkzeuge | Grype | v0.121.1 (Image per Digest in `skripte/scannen.sh`) |
| | Hadolint | v2.15.1 |
| | kubeconform | v0.8.0 |
| | actionlint | 1.7.12 |
| Pipeline | Bausteine | siehe `.github/workflows/*.yaml` (feste Commit-Kennungen, Version im Kommentar) |

## Eigene Images

| Image | Versionen | Kapitel |
|---|---|---|
| `laufzeitinfo` | 1.0.0, 1.1.0 (linux/amd64, linux/arm64) | 4, 6, 15 |
| `todo-api` | 1.0.0, 1.1.0, 1.2.0; 1.2.1 nur lokal aus dem Patch (absichtlich fehlerhaft, nicht in GHCR, Anhang G.3) | 8, 10, 26 |
| `todo-api-minimal` | 1.2.0 (ohne Shell) | 22, 23 |
| `todo-migration` | 1.0.0, 1.1.0, 1.2.0 | 8, 10, 18 |
| `todo-frontend` | 1.0.0, 1.1.0, 1.3.0 | 8, 10, 26 |
