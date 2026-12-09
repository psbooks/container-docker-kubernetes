#!/bin/sh
# Startskript OHNE exec (Kapitel 6.8): Die Shell bleibt PID 1, die Anwendung ist ihr Kindprozess.
echo "Startskript: bereite vor …"
dotnet LaufzeitInfo.dll --dauerhaft
