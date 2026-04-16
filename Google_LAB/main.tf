module "firewall" {
	source = "./modules/firewall"
}
module "vm" {
	source = "./modules/vm"
	name = "bloghost"
	zone = var.zone
	network = "default"

}

module "storage" {
	source = "./modules/storage"
	bucket_name = var.project_id
	region = var.region
	image_path 	= "my-excellent-blog.png"
	image_name 	= "my-excellent-blog.png"
}

module "sql" {
	source = "./modules/sql"
	instance_name = "blog-db"
	region = var.region
	vm_name = module.vm.name
	vm_public_ip = module.vm.public_ip
	db_user = "blogdbuser"
	db_password = var.db_password
}
