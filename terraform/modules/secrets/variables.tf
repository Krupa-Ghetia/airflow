variable "project" {
  description = "Project name, used for tagging and resource naming."
  type        = string
}

variable "environment" {
  description = "Deployment environment, used for tagging."
  type        = string
}

variable "secret_names" {
  description = "Names of secrets to create."
  type        = set(string)
  default = [
    "master-db-password",
    "app-db-password",
    "fernet-key",
    "jwt-secret",
    "session-secret",
  ]
}