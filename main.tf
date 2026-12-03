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

# Docker images
resource "docker_image" "nginx" {
  name         = "nginx:alpine"
  keep_locally = true
}

resource "docker_image" "alpine" {
  name         = "alpine:3.22"
  keep_locally = true
}

# Nginx web server
resource "docker_container" "web" {
  name  = "web"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.validation.name
  }

  volumes {
    host_path      = abspath("${path.module}/index.html")
    container_path = "/usr/share/nginx/html/index.html"
    read_only      = true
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
