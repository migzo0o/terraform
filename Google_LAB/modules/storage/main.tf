resource "google_storage_bucket" "this" {
	name = var.bucket_name
	location = var.region
}

resource "google_storage_bucket_object" "image" {
	name	= var.image_name
	bucket 	= google_storage_bucket.this.name
	source 	= var.image_path
}

resource "google_storage_bucket_iam_member" "public" {
  bucket = google_storage_bucket.this.name
  role   = "roles/storage.objectViewer"
  member = "allUsers"
}
