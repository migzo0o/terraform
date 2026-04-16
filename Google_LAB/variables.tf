variable "project_id" {}
variable "region" {
	default = "<REGION>"
}
variable "zone" {
	default = "<ZONE>"
}
variable "db_password" {
  sensitive = true
}