variable "port" {
    description = "The port of the container"
    type = number
    default = 8080
}

variable "database_url" {
    description = "The database url"
    type = string
    sensitive = true
}

variable "production" {
    description = "Whether the production environment is enabled"
    type = bool
    default = true
}

variable "github_client_id" {
    description = "The github client id"
    type = string
    sensitive = true
}

variable "github_client_secret" {
    description = "The github client secret"
    type = string
    sensitive = true
}

variable "session_secret_key" {
    description = "The session secret key"
    type = string
    sensitive = true
}