terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

# Shared network for both containers
resource "docker_network" "validation" {
  name = "validation-network"
}

# Custom application image built before deployment
data "docker_image" "web" {
  name = "validation-web:local"
}

# Alpine image for infrastructure testing
resource "docker_image" "alpine" {
  name         = "alpine:3.22"
  keep_locally = true
}

# Nginx web server
resource "docker_container" "web" {
  name  = "web"
  image = data.docker_image.web.id

  networks_advanced {
    name = docker_network.validation.name
  }
}

# Alpine container for infrastructure testing
resource "docker_container" "test_client" {
  name  = "test-client"
  image = docker_image.alpine.image_id

  command = ["sleep", "infinity"]

  networks_advanced {
    name = docker_network.validation.name
  }
}
