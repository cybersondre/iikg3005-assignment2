terraform {
  required_version = ">= 1.3.0, < 2.0.0" # your 1.13.4 fits here

  cloud {
    organization = "Cybersondre"
    workspaces { name = "staging-frontend" }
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
