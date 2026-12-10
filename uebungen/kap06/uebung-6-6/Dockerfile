# Übung 6.6 – fehlerhafte Datei zum Analysieren (Lösung: Anhang F)
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY . .
RUN dotnet publish -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/sdk:10.0
WORKDIR /app
COPY --from=build /app/out .
ENTRYPOINT dotnet LaufzeitInfo.dll
