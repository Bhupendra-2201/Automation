variable "project" {
  type        = string
  description = "The GCP Project ID where resources will be provisioned."
  default     = "project-23393c29-3172-4123-ac8"
}

variable "credentials_file" {
  type        = string
  description = "Path to the GCP Service Account JSON key file. Leave blank to use Application Default Credentials (ADC)."
  default     = "C:/My_folder/Cloud/Terraform/GCP-Terraform/project-23393c29-3172-4123-ac8-key.json"
}

variable "region" {
  type        = string
  description = "The GCP region to deploy network resources and instances."
  default     = "asia-south1"
}

variable "zone" {
  type        = string
  description = "The GCP zone where the pfSense instance will run."
  default     = "asia-south1-a"
}

variable "pfimage" {
  type        = string
  description = "The name or self_link of the custom pfSense image to boot from."
  default     = ""
}

variable "vpc_name" {
  type        = string
  description = "The name of the VPC network to be created."
  default     = "pfsense-vpc"
}

variable "subnet_name_lan" {
  type        = string
  description = "The name of the LAN subnet."
  default     = "pfsense-subnet-lan"
}

variable "subnet_ip_range_lan" {
  type        = string
  description = "The IP range in CIDR notation for the LAN subnet."
  default     = "10.10.0.0/24"
}

variable "subnet_name_wan" {
  type        = string
  description = "The name of the WAN subnet."
  default     = "pfsense-subnet-wan"
}

variable "subnet_ip_range_wan" {
  type        = string
  description = "The IP range in CIDR notation for the WAN subnet."
  default     = "10.20.0.0/24"
}

variable "admin_source_ranges" {
  type        = list(string)
  description = "Allowed IP ranges in CIDR notation for accessing WebGUI (80/443) and SSH console (22)."
  default     = ["0.0.0.0/0"]
}
