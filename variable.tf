variable "REGION" {
  default = "eu-west-2"
}

variable "KEY" {
  default = "ID_RSA.pub"
}

variable "INSTANCE_TYPE" {
  default = "t2.micro"
}

variable "VPC_CIDR" {
  default = "10.0.0.0/16"
}

variable "SUBNET_1_CIDR" {
  default = "10.0.1.0/24"
}

variable "AZ1" {
  default = ""
}

variable "PRIV_KEY_PATH" {
  default = "./ID_RSA"
}

variable "DB_PASSWORD" {
  description = "Password for the WordPress database user"
  type        = string
  sensitive   = true

  validation {
    condition     = can(regex("^[A-Za-z0-9_.-]{8,}$", var.DB_PASSWORD))
    error_message = "Use at least 8 characters from A-Z, a-z, 0-9, underscore, dot and hyphen."
  }
}

variable "DB_ROOT_PASSWORD" {
  description = "Password for the MySQL root user"
  type        = string
  sensitive   = true

  validation {
    condition     = can(regex("^[A-Za-z0-9_.-]{8,}$", var.DB_ROOT_PASSWORD))
    error_message = "Use at least 8 characters from A-Z, a-z, 0-9, underscore, dot and hyphen."
  }
}
