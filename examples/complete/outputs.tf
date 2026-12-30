output "dashboard_id" {
  description = "ID of the deployed Datadog operational dashboard"
  value       = module.datadog_observability.dashboard_id
}

output "dashboard_url" {
  description = "Direct URL to the deployed Datadog dashboard"
  value       = module.datadog_observability.dashboard_url
}

output "slo_id" {
  description = "ID of the API availability SLO"
  value       = module.datadog_observability.slo_id
}
