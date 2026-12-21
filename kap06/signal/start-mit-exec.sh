#!/bin/sh
# Startskript MIT exec (Kapitel 6.8): exec ersetzt die Shell durch die Anwendung – sie wird PID 1.
echo "Startskript: bereite vor …"
exec dotnet LaufzeitInfo.dll --dauerhaft
