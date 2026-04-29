terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
    postgresql = {
      source  = "cyrilgdn/postgresql"
      version = "~> 1.26.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "backend" {
  name         = "tetronixpetitzenkuzu/backend:latest"
  keep_locally = true
}

resource "docker_container" "backend" {

  image = docker_image.backend.image_id
  name  = "tetronix-backend"

  ports {
    internal = var.port
    external = var.port
  }

  env = [
    "PORT=${var.port}",
    "DATABASE_URL=${var.database_url}",
    "PRODUCTION=${var.production}",
    "GITHUB_CLIENT_ID=${var.github_client_id}",
    "GITHUB_CLIENT_SECRET=${var.github_client_secret}",
    "SESSION_SECRET_KEY=${var.session_secret_key}",
  ]
}

