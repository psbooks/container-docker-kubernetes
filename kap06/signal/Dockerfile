# Signal-Experiment (Kapitel 6.8): baut auf dem fertigen Image von Projekt A auf.
# Bauen (im Hauptordner des Repositorys, setzt laufzeitinfo:1.0.0 aus Kapitel 6.7 voraus):
#   docker build --build-arg SKRIPT=start-ohne-exec.sh -t signal:ohne-exec kap06/signal
#   docker build --build-arg SKRIPT=start-mit-exec.sh  -t signal:mit-exec kap06/signal
FROM laufzeitinfo:1.0.0
ARG SKRIPT
COPY --chmod=755 ${SKRIPT} /app/start.sh
ENTRYPOINT ["/app/start.sh"]
