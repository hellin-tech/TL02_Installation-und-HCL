# T-02: HCL-Syntax Grundlagen
# Ergänze die TODO-Stellen mit den richtigen HCL-Konstrukten

terraform {
  required_version = ">= 1.0.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
  }
}

# TODO 1: Erstelle eine lokale Variable (locals-Block)
# Der Block soll enthalten:
# - project_name  = "NovaTech"
# - environment   = "development"
# - team_members  = eine Liste mit ["Tom", "Nina", "Markus"]
# - server_config = eine Map mit { cpu = "2", memory = "4GB", disk = "100GB" }

# locals {
# }

# TODO 2: Erstelle eine local_file Ressource
# - filename: "output/team.txt"
# - content: Nutze String-Interpolation mit den locals:
#   "Projekt: ${local.project_name}\nTeam: ${join(", ", local.team_members)}"

# TODO 3: Erstelle einen Output-Block
# - Name: "project_info"
# - value: "Projekt ${local.project_name} läuft in ${local.environment}"
# - description: "Projektinformationen"
