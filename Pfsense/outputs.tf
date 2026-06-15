output "pfsense_static_ip" {
  description = "The reserved regional static external IP address assigned to pfSense WAN interface."
  value       = google_compute_address.pfsense_wan_static_ip.address
}

output "webgui_http_url" {
  description = "Temporary WebGUI HTTP URL for initial configuration (requires running 'pfctl -d' on console on first boot)."
  value       = "http://${google_compute_address.pfsense_wan_static_ip.address}"
}

output "webgui_https_url" {
  description = "Secure WebGUI HTTPS URL once SSL/TLS configuration is completed."
  value       = "https://${google_compute_address.pfsense_wan_static_ip.address}"
}

output "gcloud_serial_console_command" {
  description = "The gcloud CLI command to connect directly to the pfSense VM's serial port."
  value       = "gcloud compute connect-to-serial-port ${google_compute_instance.default.name} --zone=${var.zone} --project=${var.project} --port=1"
}
