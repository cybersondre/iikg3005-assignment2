terraform {
  required_version = ">= 1.3.0" 

  cloud {
    organization = "Cybersondre"
    workspaces { name = "prod-frontend" }
  }

  required_providers {
    tfe = {
      source  = "hashicorp/tfe"
      version = "~> 0.70"
    }
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 3.3"
    }
  }
}

provider "openstack" {}
provider "tfe" {}
