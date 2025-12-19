module "network" {
  source = "../../modules/network"
  vpc_name = "prod-vpc"
  region = var.region
}


module "gke" {
  source = "../../modules/gke"
  project_id = var.project_id
  region = var.region
  vpc_id = module.network.vpc_id
  subnet_id = module.network.subnet_id
  domains = ["app.example.com"]
}


module "storage" {
  source = "../../modules/storage"
  project_id = var.project_id
  location = var.region
}


module "bigquery" {
  source = "../../modules/bigquery"
  location = var.region
}