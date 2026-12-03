{{- define "contract-smoke.fullname" -}}
{{ .Release.Name }}
{{- end }}
{{- define "contract-smoke.labels" -}}
app.kubernetes.io/name: contract-smoke
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
