resource "google_compute_instance" "this" {
	name = var.name
	machine_type = var.type
	zone = var.zone
	
	boot_disk {
		initialize_params {
			image = "debian-cloud/debian-12"
		}
	}
	
	network_interface {
		network = var.network
		access_config {}
	}
	
	metadata_startup_script = file("${path.module}/startup.sh")
	
	tags = ["web", "http-server"]
}
