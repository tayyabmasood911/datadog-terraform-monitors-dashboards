# :rocket: Datadog Terraform Monitors & Dashboards

<p align="center">
  <img src="docs/images/architecture-white.jpg" alt="Datadog Architecture Blueprint" width="100%" style="border-radius: 8px;" />
</p>

<div align="center">

[![Status](https://img.shields.io/badge/status-production--ready-brightgreen?style=for-the-badge&logo=git)]()
[![Domain](https://img.shields.io/badge/domain-Cloud--Observability--and--SRE-blueviolet?style=for-the-badge)]()
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg?style=for-the-badge&logo=github)](https://github.com/tayyabmasood911/datadog-terraform-monitors-dashboards/pulls)
[![Security Hardened](https://img.shields.io/badge/security-hardened-red?style=for-the-badge&logo=shield)]()

</div>

---

## :memo: Executive Summary

**Datadog Terraform Monitors Dashboards** is a production-grade Infrastructure-as-Code (IaC) repository that automates the deployment of mission-critical Datadog observability resources. It codifies Service Level Objectives (SLOs), multi-burn-rate alerting, anomaly detection monitors, composite outage detection, and executive SRE operational cockpits.

Key operational outcomes:
- **Resilience:** Multi-window, multi-burn-rate alerts catch service degradation before error budgets are consumed.
- **Precision:** Automated anomaly detection and composite monitors eliminate notification fatigue and false positives.
- **Visibility:** Centralized executive dashboard combining real-time throughput, latency percentiles (p50/p95/p99), error rates, and dependency mapping.
- **GitOps Rigor:** Declarative monitor, SLO, and dashboard definitions validated in CI via `terraform fmt`, `terraform validate`, and `pytest`.

---

## :building_construction: System Architecture

```text
+---------------------------------------------------------------------------------------------------+
|                         Datadog Terraform Observability Architecture Blueprint                    |
|                                                                                                   |
|   +--------------------------+         +--------------------------+         +-----------------+   |
|   |   Application Services   |  OTLP   | Datadog Ingestion Engine | Metric  | Timeseries DB   |   |
|   | (APM, Traces, 5xx Hits)  | ======> |  (Normalization & Tags)  | ======> | & Trace Storage |   |
|   +--------------------------+         +--------------------------+         +-----------------+   |
|                 |                                    |                               |            |
|                 v                                    v                               v            |
|   +--------------------------+         +--------------------------+         +-----------------+   |
|   | Host & Container Metrics |         |  SLI / SLO Calculations  |         | Anomaly & ML    |   |
|   |  (CPU, Memory, IOPS)     |         |   (Rolling 7d/30d/90d)   |         | Outlier Engine  |   |
|   +--------------------------+         +--------------------------+         +-----------------+   |
|                                                      |                                            |
|                                                      v                                            |
|                                        +--------------------------+                               |
|                                        |  Terraform Monitor Layer |                               |
|                                        | - p95 Latency Threshold  |                               |
|                                        | - HTTP 5xx Error Spike   |                               |
|                                        | - Fast/Slow SLO Burn Rate|                               |
|                                        | - Composite Outage Alert |                               |
|                                        +--------------------------+                               |
|                                                      |                                            |
|                                                      v                                            |
|                                +--------------------------------------+                           |
|                                |   Incident Escalation & Dashboards   |                           |
|                                | - PagerDuty P1/P2 Trigger            |                           |
|                                | - Slack #sre-alerts Channel          |                           |
|                                | - SRE Operational Cockpit UI         |                           |
|                                +--------------------------------------+                           |
+---------------------------------------------------------------------------------------------------+
```

---

## :sparkles: Key Enterprise Capabilities

- :zap: **Multi-Window Multi-Burn-Rate Alerts:** Implements Google SRE handbook best practices to trigger pages on rapid budget consumption (14.4x burn rate) and tickets on slow burn (6x burn rate).
- :shield: **Composite Monitor Correlation:** Interlocks API latency and 5xx error spikes to confirm genuine outages before paging on-call engineers.
- :chart_with_upwards_trend: **Rolling SLO Calculations:** Tracks 99.9% availability targets across 7-day, 30-day, and 90-day compliance windows.
- :mag: **Dynamic Anomaly Detection:** Leverages Datadog machine learning algorithms to isolate memory leaks and resource spikes against historical seasonality.
- :computer: **Automated SRE Dashboarding:** Programmatically constructs multi-widget operational dashboards including latency distributions, throughput graphs, and upstream/downstream service topologies.

---

## :file_folder: Repository Directory Structure

```text
.
|-- .github/             # Automated CI workflows for Terraform linting and validation
|-- config/              # Example environment variable templates
|-- docs/
|   `-- images/          # White-theme architectural blueprints and vector diagrams
|       |-- architecture.svg
|       `-- architecture-white.jpg
|-- examples/
|   `-- complete/        # Runnable example invoking the root module
|-- tests/               # Python-based structural validation tests
|-- .gitattributes       # Linguist configuration ensuring accurate language detection
|-- .gitignore           # Ignore state, tfvars, and local caches
|-- backend.tf.example   # Remote S3 state backend template
|-- dashboards.tf        # Declarative Datadog SRE cockpit dashboard configuration
|-- LICENSE              # MIT Open Source License
|-- main.tf              # Provider configuration, latency, error, and composite monitors
|-- Makefile             # Operational targets for formatting, linting, and testing
|-- outputs.tf           # Exported monitor IDs, SLO identifiers, and dashboard URLs
|-- README.md            # Enterprise architectural documentation
|-- SECURITY.md          # Vulnerability disclosure and security policy
|-- slo.tf               # Service Level Objectives and burn rate alerting rules
`-- variables.tf         # Parameterized configuration inputs and thresholds
```

---

## :zap: Quick Start & Deployment

### Prerequisites
- Terraform `>= 1.5.0`
- Datadog Account with Admin or SRE role
- Datadog API Key & Application Key

### Deployment Steps
```bash
# 1. Clone the repository
git clone https://github.com/tayyabmasood911/datadog-terraform-monitors-dashboards.git
cd datadog-terraform-monitors-dashboards

# 2. Configure authentication credentials
export DATADOG_API_KEY="your-datadog-api-key"
export DATADOG_APP_KEY="your-datadog-app-key"
export DATADOG_API_URL="https://api.datadoghq.com/" # or https://api.datadoghq.eu/

# 3. Initialize Terraform and validate syntax
terraform init
terraform fmt -check
terraform validate

# 4. Review deployment execution plan
terraform plan -var="environment=production" -var="service_name=checkout-api"

# 5. Apply the configuration
terraform apply -auto-approve -var="environment=production" -var="service_name=checkout-api"
```

### Live Dashboard Screenshot

No synthetic dashboard screenshots are included in this repository. Once you deploy this stack to a live Datadog account with active APM trace data, capture a screenshot from the exported `dashboard_url` output and add it under `docs/images/`.

---

## :gear: Configuration Reference

| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `datadog_api_key` | string (sensitive) | *Required* | Datadog API Key used for authenticated API interaction |
| `datadog_app_key` | string (sensitive) | *Required* | Datadog Application Key for resource modification |
| `datadog_api_url` | string | `https://api.datadoghq.com/` | Target Datadog datacenter endpoint |
| `environment` | string | `production` | Deployment environment tier (`production`, `staging`) |
| `service_name` | string | `core-api` | Target APM service identifier to bind monitors and metrics |
| `alert_recipients` | list(string) | `["@pagerduty-production", "@slack-sre-alerts"]` | Escalation channels and notification targets |
| `p95_latency_threshold_sec` | number | `0.5` | p95 response time threshold in seconds before triggering alert |
| `error_rate_threshold_percent` | number | `1.0` | 5xx HTTP error percentage threshold triggering high-priority alert |

---

## :lock: Security, Compliance & Governance

1. **Zero Hardcoded Secrets:** All API and application keys are consumed dynamically via environment variables or secret vaults.
2. **Strict Least-Privilege Scoping:** Datadog application keys must be scoped exclusively to monitor and dashboard management privileges.
3. **Audit Trail Logging:** All configuration alterations are committed through git history and tracked within Datadog Event Stream audit logs.
4. **Resilient Notification Delivery:** Critical monitors leverage multi-channel notification paths to guarantee on-call alerting during network partitioning.

---

## :bust_in_silhouette: Author & Maintainer

**Tayyab Masood**  
Cloud Solutions Architect & Senior DevOps Engineer  
- :globe_with_meridians: **GitHub:** [@tayyabmasood911](https://github.com/tayyabmasood911)  
- :scroll: **Certification:** AWS Certified Solutions Architect - Associate  

---

## :page_facing_up: License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.
