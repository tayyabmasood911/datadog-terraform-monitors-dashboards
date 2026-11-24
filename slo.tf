# -----------------------------------------------------------------------------
# Service Level Objective (SLO) Definition
# -----------------------------------------------------------------------------
resource "datadog_service_level_objective" "api_availability" {
  name        = "[${var.environment}] ${var.service_name} - 99.9% API Availability SLO"
  type        = "metric"
  description = "Tracks successful HTTP responses (non-5xx) over 7d, 30d, and 90d rolling evaluation windows."

  query {
    numerator   = "sum:trace.http.request.hits{env:${var.environment},service:${var.service_name},!http.status_class:5xx}.as_count()"
    denominator = "sum:trace.http.request.hits{env:${var.environment},service:${var.service_name}}.as_count()"
  }

  thresholds {
    timeframe = "7d"
    target    = 99.9
    warning   = 99.95
  }

  thresholds {
    timeframe = "30d"
    target    = 99.9
    warning   = 99.95
  }

  thresholds {
    timeframe = "90d"
    target    = 99.9
    warning   = 99.95
  }

  tags = [
    "env:${var.environment}",
    "service:${var.service_name}",
    "managed-by:terraform",
    "slo:availability"
  ]
}

# -----------------------------------------------------------------------------
# Multi-Window Multi-Burn-Rate SLO Monitor
# -----------------------------------------------------------------------------
resource "datadog_monitor" "slo_burn_rate" {
  name    = "[${var.environment}] ${var.service_name} - Rapid SLO Error Budget Burn Rate"
  type    = "slo alert"
  message = "Rapid error budget consumption detected for ${var.service_name}. Error budget will exhaust prematurely.\n\nNotify: ${join(" ", var.alert_recipients)}"
  query   = "burn_rate(\"${datadog_service_level_objective.api_availability.id}\").over(\"1h\").long_window(\"1h\").short_window(\"5m\") > 14.4"

  monitor_thresholds {
    critical = 14.4
    warning  = 6.0
  }

  priority = 1
  tags = [
    "env:${var.environment}",
    "service:${var.service_name}",
    "managed-by:terraform",
    "type:slo-burn-rate"
  ]
}
