variable "datadog_api_key" {
  type        = string
  description = "Datadog API Key for authentication"
  sensitive   = true
}

variable "datadog_app_key" {
  type        = string
  description = "Datadog Application Key for authentication"
  sensitive   = true
}

variable "datadog_api_url" {
  type        = string
  description = "Datadog API base URL (e.g., https://api.datadoghq.com or https://api.datadoghq.eu)"
  default     = "https://api.datadoghq.com/"
}

variable "environment" {
  type        = string
  description = "Deployment target environment (e.g. production, staging)"
  default     = "production"
}

variable "service_name" {
  type        = string
  description = "Target service name for APM traces and monitors"
  default     = "core-api"
}

variable "alert_recipients" {
  type        = list(string)
  description = "Notification targets for alerts (Slack, PagerDuty, emails)"
  default     = ["@pagerduty-production", "@slack-sre-alerts"]
}

variable "p95_latency_threshold_sec" {
  type        = number
  description = "Critical threshold in seconds for p95 API response time"
  default     = 0.5
}

variable "error_rate_threshold_percent" {
  type        = number
  description = "Critical threshold percentage for HTTP 5xx errors"
  default     = 1.0
}
