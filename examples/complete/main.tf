terraform {
  required_version = ">= 1.5.0"
  required_providers {
    datadog = {
      source  = "DataDog/datadog"
      version = "~> 3.30"
    }
  }
}

module "datadog_observability" {
  source = "../../"

  datadog_api_key              = var.datadog_api_key
  datadog_app_key              = var.datadog_app_key
  datadog_api_url              = var.datadog_api_url
  environment                  = var.environment
  service_name                 = var.service_name
  alert_recipients             = var.alert_recipients
  p95_latency_threshold_sec    = 0.5
  error_rate_threshold_percent = 1.0
}
