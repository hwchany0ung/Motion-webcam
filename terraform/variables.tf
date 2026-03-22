variable "db_password" {
  description = "RDS and Lambda DB password"
  type        = string
  sensitive   = true
}
