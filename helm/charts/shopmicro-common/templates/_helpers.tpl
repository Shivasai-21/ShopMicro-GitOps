{{/*
Generate application name.
*/}}
{{- define "shopmicro-common.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Generate fully qualified application name.
*/}}
{{- define "shopmicro-common.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name (include "shopmicro-common.name" .) | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}

{{/*
Common Kubernetes labels.
*/}}
{{- define "shopmicro-common.labels" -}}
app.kubernetes.io/name: {{ include "shopmicro-common.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" }}
{{- end }}

{{/*
Selector labels.
*/}}
{{- define "shopmicro-common.selectorLabels" -}}
app.kubernetes.io/name: {{ include "shopmicro-common.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}