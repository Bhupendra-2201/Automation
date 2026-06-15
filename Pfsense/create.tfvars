# GCP Project and Credentials
project          = "project-23393c29-3172-4123-ac8"
credentials_file = "C:/My_folder/Cloud/Terraform/GCP-Terraform/project-23393c29-3172-4123-ac8-key.json"

# Regional Settings
region = "asia-south1"
zone   = "asia-south1-c"

# Custom pfSense Image (found in project)
pfimage = "pfsense-configured-image"

# Network Configuration
vpc_name            = "pfsense-vpc"
subnet_name_lan     = "pfsense-subnet-lan"
subnet_ip_range_lan = "10.10.0.0/24"
subnet_name_wan     = "pfsense-subnet-wan"
subnet_ip_range_wan = "10.20.0.0/24"

# Administrative Access Limits
# Recommended: Replace "0.0.0.0/0" with your office/home IP CIDR (e.g., "198.51.100.50/32")
admin_source_ranges = [
  "0.0.0.0/0"
]
