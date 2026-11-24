terraform {
  required_version = ">= 1.5.0"
  required_providers {
    datadog = {
      source  = "DataDog/datadog"
      version = "~> 3.30"
    }
  }
}

provider "datadog" {
  api_key = var.datadog_api_key
  app_key = var.datadog_app_key
  api_url = var.datadog_api_url
}

# -----------------------------------------------------------------------------
# Latency & Throughput Monitors
# -----------------------------------------------------------------------------
resource "datadog_monitor" "latency" {
  name               = "[${var.environment}] ${var.service_name} - High p95 API Latency"
  type               = "query alert"
  message            = "API latency has exceeded ${var.p95_latency_threshold_sec}s for >5m.\n\nNotify: ${join(" ", var.alert_recipients)}"
  escalation_message = "API latency remains critically degraded after 15m. Escalating to SRE incident commander."
  query              = "avg(last_5m):p95:trace.http.request.duration{env:${var.environment},service:${var.service_name}} > ${var.p95_latency_threshold_sec}"

  monitor_thresholds {
    critical = var.p95_latency_threshold_sec
    warning  = var.p95_latency_threshold_sec * 0.8
  }

  notify_no_data    = false
  renotify_interval = 60
  priority          = 2

  tags = [
    "env:${var.environment}",
    "service:${var.service_name}",
    "managed-by:terraform",
    "tier:critical"
  ]
}

# -----------------------------------------------------------------------------
# HTTP 5xx Error Rate Monitor
# -----------------------------------------------------------------------------
resource "datadog_monitor" "error_rate" {
  name               = "[${var.environment}] ${var.service_name} - High 5xx HTTP Error Rate"
  type               = "query alert"
  message            = "HTTP 5xx error rate has exceeded ${var.error_rate_threshold_percent}%.\n\nNotify: ${join(" ", var.alert_recipients)}"
  escalation_message = "Elevated 5xx errors continuing. Investigate downstream dependencies immediately."
  query              = "avg(last_5m):(sum:trace.http.request.errors{env:${var.environment},service:${var.service_name}}.as_count() / sum:trace.http.request.hits{env:${var.environment},service:${var.service_name}}.as_count()) * 100 > ${var.error_rate_threshold_percent}"

  monitor_thresholds {
    critical          = var.error_rate_threshold_percent
    warning           = var.error_rate_threshold_percent * 0.5
    critical_recovery = var.error_rate_threshold_percent * 0.2
  }

  notify_no_data    = false
  renotify_interval = 30
  priority          = 1

  tags = [
    "env:${var.environment}",
    "service:${var.service_name}",
    "managed-by:terraform",
    "tier:critical"
  ]
}

# -----------------------------------------------------------------------------
# System & Infrastructure Metrics
# -----------------------------------------------------------------------------
resource "datadog_monitor" "cpu_utilization" {
  name    = "[${var.environment}] ${var.service_name} - High CPU Utilization"
  type    = "metric alert"
  message = "CPU utilization exceeded 85% across service instances.\n\nNotify: ${join(" ", var.alert_recipients)}"
  query   = "avg(last_10m):avg:system.cpu.user{env:${var.environment},service:${var.service_name}} > 85"

  monitor_thresholds {
    critical = 85
    warning  = 75
  }

  notify_no_data    = false
  renotify_interval = 60
  priority          = 3

  tags = [
    "env:${var.environment}",
    "service:${var.service_name}",
    "managed-by:terraform"
  ]
}

resource "datadog_monitor" "memory_leak" {
  name    = "[${var.environment}] ${var.service_name} - Memory Growth Anomaly"
  type    = "query alert"
  message = "Container memory consumption is exhibiting abnormal monotonic growth indicative of a leak.\n\nNotify: ${join(" ", var.alert_recipients)}"
  query   = "avg(last_30m):anomalies(avg:system.mem.used{env:${var.environment},service:${var.service_name}}, 'agile', 2, direction='above', alert_window='last_15m', interval=60, count_default_zero='true') >= 1"

  monitor_thresholds {
    critical = 1
  }

  notify_no_data = false
  priority       = 3

  tags = [
    "env:${var.environment}",
    "service:${var.service_name}",
    "managed-by:terraform"
  ]
}

# -----------------------------------------------------------------------------
# Composite Health Outage Monitor
# -----------------------------------------------------------------------------
resource "datadog_monitor" "composite_service_health" {
  name    = "[${var.environment}] ${var.service_name} - Composite Outage Alert (Latency & Errors)"
  type    = "composite"
  message = "CRITICAL OUTAGE: Both latency and error rate monitors have breached critical thresholds concurrently!\n\nNotify: ${join(" ", var.alert_recipients)}"
  query   = "${datadog_monitor.latency.id} && ${datadog_monitor.error_rate.id}"

  notify_no_data    = false
  renotify_interval = 15
  priority          = 1

  tags = [
    "env:${var.environment}",
    "service:${var.service_name}",
    "managed-by:terraform",
    "type:composite"
  ]
}
