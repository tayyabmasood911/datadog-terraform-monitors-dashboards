output "monitor_latency_id" {
  description = "ID of the p95 latency Datadog monitor"
  value       = datadog_monitor.latency.id
}

output "monitor_error_rate_id" {
  description = "ID of the 5xx HTTP error rate monitor"
  value       = datadog_monitor.error_rate.id
}

output "monitor_composite_id" {
  description = "ID of the composite outage alert monitor"
  value       = datadog_monitor.composite_service_health.id
}

output "slo_id" {
  description = "ID of the 99.9% API availability service level objective"
  value       = datadog_service_level_objective.api_availability.id
}

output "dashboard_id" {
  description = "ID of the deployed Datadog operational dashboard"
  value       = datadog_dashboard.service_overview.id
}

output "dashboard_url" {
  description = "Direct URL to access the deployed Datadog dashboard"
  value       = datadog_dashboard.service_overview.url
}
