variable "datadog_api_key" {
  type        = string
  description = "Datadog API key (supply via TF_VAR_datadog_api_key or secret manager)"
  sensitive   = true
}

variable "datadog_app_key" {
  type        = string
  description = "Datadog Application key (supply via TF_VAR_datadog_app_key or secret manager)"
  sensitive   = true
}

variable "datadog_api_url" {
  type        = string
  description = "Datadog API endpoint URL"
  default     = "https://api.datadoghq.com/"
}

variable "environment" {
  type        = string
  description = "Deployment environment label"
  default     = "production"
}

variable "service_name" {
  type        = string
  description = "APM service identifier"
  default     = "checkout-api"
}

variable "alert_recipients" {
  type        = list(string)
  description = "Alert destination handles"
  default     = ["@slack-sre-alerts"]
}
