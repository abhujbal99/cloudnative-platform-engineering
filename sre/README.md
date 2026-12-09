# SRE objectives — initial proposal

For the demo API, define measurable service-level indicators:

- Availability: successful HTTP requests / total valid HTTP requests.
- Latency: proportion of requests completing under a defined threshold.
- Error rate: HTTP 5xx responses / total requests.
- Saturation: CPU and memory utilization against resource limits.

Initial learning target (not a production guarantee): 99.5% monthly availability and p95 latency below 300 ms under a documented test load.

Add Prometheus recording rules, alert thresholds, error-budget policy and incident runbooks in the observability milestone.
