# Complete Example — Datadog Monitors, SLOs & Dashboard

This example invokes the root `datadog-terraform-monitors-dashboards` module for a sample `checkout-api` service.

## Usage

```bash
export TF_VAR_datadog_api_key="REPLACE_WITH_API_KEY"
export TF_VAR_datadog_app_key="REPLACE_WITH_APP_KEY"

terraform init
terraform plan
terraform apply
```

## Screenshot Note

This repository does not ship synthetic dashboard screenshots. After applying to a live Datadog account with active APM telemetry, capture a screenshot from the exported `dashboard_url` output and commit it under `docs/images/`.
