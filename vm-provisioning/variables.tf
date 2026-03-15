variable "project_id" {
  description = "Aapki GCP Project ID"
  type        = string
}

variable "region" {
  default = "asia-south1"
}

variable "zone" {
  default = "asia-south1-a"
}

variable "rhel_image" {
  default = "rhel-cloud/rhel-9" # Pay-As-You-Go image
}
