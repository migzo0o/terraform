variable "instance_name" 	{}
variable "region" 		 	{}
variable "database_version"	{
	default = "MYSQL_8_0"
}
variable "teir"				{
	default = "db-f1-micro"
}
variable "vm_name" {}
variable "vm_public_ip" {}
variable "db_user" 		 	{}
variable "db_password"	 	{
	sensitive = true
}
