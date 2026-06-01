# T-02: Terraform Installation und HCL-Syntax

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new?quickstart=1)

## NovaTech-Szenario
Tom Richter hat Terraform als IaC-Tool ausgewählt. Jetzt muss er die HCL-Syntax (HashiCorp Configuration Language) lernen, um die ersten Infrastruktur-Definitionen zu schreiben. Nina schaut über die Schulter: "Das sieht ja fast aus wie JSON, nur lesbarer!"

## Lernziele
- Terraform installieren und konfigurieren
- HCL-Syntax verstehen (Blöcke, Attribute, Expressions)
- Provider konfigurieren
- Ressourcen definieren und erstellen
- `terraform fmt` und `terraform validate` nutzen

## 🚀 Schnellstart mit GitHub Codespaces

1. Klicke auf **"Open in GitHub Codespaces"**
2. Terraform und TFLint sind vorinstalliert
3. VS Code formatiert `.tf`-Dateien automatisch beim Speichern

### Was ist vorinstalliert?
- Terraform CLI + TFLint
- Docker Engine (für Docker-Provider)
- VS Code Terraform Extension mit Syntax-Highlighting und Auto-Format

## Aufgaben

### Aufgabe 1: HCL-Syntax erkunden
Öffne `aufgaben/hcl_basics.tf` und ergänze die fehlenden HCL-Konstrukte (TODO-Kommentare).

### Aufgabe 2: Provider und Ressourcen
Vervollständige `aufgaben/docker_provider.tf` — erstelle einen Nginx-Container mit dem Docker-Provider.
```bash
cd aufgaben
terraform init
terraform plan
terraform apply
```

### Aufgabe 3: Formatierung und Validierung
```bash
terraform fmt -check    # Prüfe Formatierung
terraform fmt           # Auto-Format
terraform validate      # Syntaxprüfung
tflint                  # Linting
```

## Lösung
Die Musterlösungen findest du im Ordner `loesung/`.
