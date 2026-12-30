# -----------------------------------------------------------------------------
# Datadog Executive & SRE Operational Dashboard
# -----------------------------------------------------------------------------
resource "datadog_dashboard" "service_overview" {
  title        = "[${var.environment}] ${var.service_name} - SRE Operational Cockpit"
  description  = "Enterprise operational dashboard tracking service health, latency percentiles, error budgets, and infrastructure metrics."
  layout_type  = "ordered"
  is_read_only = true

  widget {
    alert_value_definition {
      alert_id  = datadog_monitor.error_rate.id
      precision = 2
      unit      = "%"
      title     = "Live HTTP 5xx Error Rate"
    }
  }

  widget {
    timeseries_definition {
      title = "Request Throughput & Volume (Hits/sec)"
      request {
        q            = "sum:trace.http.request.hits{env:${var.environment},service:${var.service_name}}.as_rate()"
        display_type = "bars"
      }
    }
  }

  widget {
    timeseries_definition {
      title = "Latency Percentiles (p50, p90, p95, p99)"
      request {
        q            = "p50:trace.http.request.duration{env:${var.environment},service:${var.service_name}}"
        display_type = "line"
      }
      request {
        q            = "p95:trace.http.request.duration{env:${var.environment},service:${var.service_name}}"
        display_type = "line"
      }
      request {
        q            = "p99:trace.http.request.duration{env:${var.environment},service:${var.service_name}}"
        display_type = "line"
      }
    }
  }

  widget {
    servicemap_definition {
      service = var.service_name
      filters = ["env:${var.environment}"]
      title   = "Upstream & Downstream Service Dependencies"
    }
  }

  tags = [
    "env:${var.environment}",
    "service:${var.service_name}",
    "managed-by:terraform"
  ]
}
