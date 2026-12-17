terraform {
  required_providers {
    kubernetes = {
      source = "hashicorp/kubernetes"
    }
  }
}

variable "environment" {
  description = "Target deployment environment tier."
  type        = string
}

variable "kubernetes_namespaces" {
  description = "Names of the Kubernetes namespaces to manage."
  type        = list(string)
}

variable "business_unit_namespaces" {
  description = "Map of business-unit namespace names to business-unit labels."
  type        = map(string)
}
