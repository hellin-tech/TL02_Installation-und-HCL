terraform {
  required_version = ">= 1.0.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx" {
  name         = "nginx:1.25-alpine"
  keep_locally = false
}

resource "docker_container" "novatech_web" {
  name  = "novatech-web"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = 8080
  }

  restart = "unless-stopped"
}

output "container_id" {
  value       = docker_container.novatech_web.id
  description = "ID des NovaTech Web-Containers"
}

output "container_name" {
  value       = docker_container.novatech_web.name
  description = "Name des Containers"
}
