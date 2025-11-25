variable "vpc_cidr_block" {
  type        = string
  description = "CIDR block for the VPC"
}

variable "web_subnet_cidr" {
  type        = string
  description = "CIDR block for the web (public) subnet"
}

variable "app_subnet_cidr" {
  type        = string
  description = "CIDR block for the app (private) subnet"
}

variable "db_subnet_cidr" {
  type        = string
  description = "CIDR block for the db (private) subnet"
}

variable "public_subnet_az" {
  type        = string
  description = "Availability Zone for the subnets"
}

variable "name" {
  type        = string
  description = "Prefix used for naming resources"
}
