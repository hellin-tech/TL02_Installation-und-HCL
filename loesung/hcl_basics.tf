terraform {
  required_version = ">= 1.0.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
  }
}

locals {
  project_name = "NovaTech"
  environment  = "development"
  team_members = ["Tom", "Nina", "Markus"]
  server_config = {
    cpu    = "2"
    memory = "4GB"
    disk   = "100GB"
  }
}

resource "local_file" "team" {
  filename = "${path.module}/output/team.txt"
  content  = "Projekt: ${local.project_name}\nUmgebung: ${local.environment}\nTeam: ${join(", ", local.team_members)}\nServer: ${local.server_config.cpu} CPUs, ${local.server_config.memory} RAM, ${local.server_config.disk} Disk"
}

output "project_info" {
  value       = "Projekt ${local.project_name} läuft in ${local.environment}"
  description = "Projektinformationen"
}
