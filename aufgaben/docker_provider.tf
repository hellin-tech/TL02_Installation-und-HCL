# T-02: Docker-Provider — Erstelle einen Container mit Terraform
# Hinweis: Docker muss laufen (in Codespaces automatisch)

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

# TODO 1: Erstelle eine docker_image Ressource für nginx
# Dokumentation: https://registry.terraform.io/providers/kreuzwerker/docker/latest/docs/resources/image
# resource "docker_image" "nginx" {
#   name = ???
# }

# TODO 2: Erstelle eine docker_container Ressource
# - name: "novatech-web"
# - image: Referenz auf das Image oben (docker_image.nginx.image_id)
# - ports: interner Port 80 → externer Port 8080
# resource "docker_container" "novatech_web" {
#   name  = ???
#   image = ???
#   ports {
#     internal = ???
#     external = ???
#   }
# }

# TODO 3: Output mit der Container-ID
# output "container_id" {
#   value = ???
# }
