{{/* Gemeinsame Labels (empfohlene Labels, Kapitel 13.6) */}}
{{- define "laufzeitinfo.labels" -}}
app.kubernetes.io/name: laufzeitinfo
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/component: demo
app.kubernetes.io/part-of: lernen
app.kubernetes.io/version: {{ .Values.image.tag | default .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}
{{- define "laufzeitinfo.selectorLabels" -}}
app.kubernetes.io/name: laufzeitinfo
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}
