resource "google_sql_database_instance" "this" {
	name = var.instance_name
	region = var.region
	database_version = var.database_version
	
	settings {
		tier = var.teir
		
		ip_configuration {
			ipv4_enabled = true
			
			authorized_networks {
				name = var.vm_name
				value = "${var.vm_public_ip}/32"
			}
		}
	}
	
	deletion_protection = false
}

resource "google_sql_database" "db" {
  name     = "blogdb"
  instance = google_sql_database_instance.this.name
}

resource "google_sql_user" "user" {
	name = var.db_user
	password = var.db_password
	instance = google_sql_database_instance.this.name
}
