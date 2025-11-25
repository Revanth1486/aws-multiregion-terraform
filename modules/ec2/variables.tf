variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "Instance type"
  type        = string
  default     = "t2.micro"
}

variable "subnet_id" {
  description = "Subnet ID where to launch the EC2"
  type        = string
}

variable "security_group_ids" {
  description = "Security groups for the EC2"
  type        = list(string)
}

variable "key_name" {
  description = "Name of existing key pair"
  type        = string
}

variable "instance_name" {
  description = "Tag Name for EC2"
  type        = string
  default     = "web-ec2"
}
