# By default, truenas/truenas reads authentication from environment variables:
#   TRUENAS_ENDPOINT (e.g. "wss://192.168.1.20/api/current")
#   TRUENAS_API_KEY  (e.g. "1-xxxxxxxxxxxxxxxxxxxxxxxx")
#   TRUENAS_USERNAME (optional; required with API key for SCRAM-SHA-512 auth)
#
# When using mise, these are loaded automatically from ~/.mise/.env.
# Any non-null variables below override the corresponding environment variable.
provider "truenas" {
  endpoint = var.truenas_endpoint
  api_key  = var.truenas_api_key
  username = var.truenas_username
  insecure = var.truenas_insecure
  ca_cert  = var.truenas_ca_cert
}
