module "resource_group" {
  source = "../../../modules/azure/resource-group"
}

module "vnet" {
  source = "../../../modules/azure/vnet"
}

module "subnet" {
  source = "../../../modules/azure/subnet"
}