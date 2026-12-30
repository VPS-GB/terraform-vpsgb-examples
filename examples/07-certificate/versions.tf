terraform {
  required_version = ">= 1.14"

  required_providers {
    vpsgb = {
      source  = "vps-gb/vpsgb"
      version = "~> 0.1"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
  }
}

# The token is read from the VPSGB_TOKEN environment variable.
provider "vpsgb" {}
