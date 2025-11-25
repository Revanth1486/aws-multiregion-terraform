module "primary_vpc" {
  source = "./modules/vpc"

  vpc_cidr_block = "10.0.0.0/16"

  web_subnet_cidr = "10.0.1.0/24" # public (web)
  app_subnet_cidr = "10.0.2.0/24" # private (app)
  db_subnet_cidr  = "10.0.3.0/24" # private (db)

  public_subnet_az = "ap-south-1a"

  name = "primary"
}

resource "aws_security_group" "primary_web_sg" {
  name        = "primary-web-sg"
  description = "Allow SSH"
  vpc_id      = module.primary_vpc.vpc_id # from vpc module output

  ingress {
    description      = "SSH from anywhere"
    from_port        = 22
    to_port          = 22
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }
    ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

}

# Find latest Ubuntu 20.04 LTS AMI in this region
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical (Ubuntu) official account

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }

}
variable "key_name" {
  description = "Existing EC2 key pair name"
  type        = string
}




module "primary_web_ec2" {
  source             = "./modules/ec2"
  ami_id             = data.aws_ami.ubuntu.id
  instance_type      = "t3.micro"
  subnet_id          = module.primary_vpc.web_subnet_id
  security_group_ids = [aws_security_group.primary_web_sg.id]
  key_name           = var.key_name
  instance_name      = "primary-web-ec2"
}
output "primary_web_ec2_public_ip" {
  value = module.primary_web_ec2.public_ip
}

