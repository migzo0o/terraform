resource "google_compute_firewall" "this" {
	name = "allow-http-ssh"
	network = var.network
	
	allow {
		protocol = "tcp"
		ports	 = ["22", "80"]
	}
	
	source_ranges = ["0.0.0.0/0"]
}
