########################
# VPC
########################
resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr_block
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.name}-vpc"
  }
}

########################
# Web subnet (PUBLIC)
########################
resource "aws_subnet" "web" {
  vpc_id                  = aws_vpc.this.id
  cidr_block              = var.web_subnet_cidr
  availability_zone       = var.public_subnet_az
  map_public_ip_on_launch = true  # public

  tags = {
    Name = "${var.name}-web-subnet"
  }
}

########################
# App subnet (PRIVATE)
########################
resource "aws_subnet" "app" {
  vpc_id                  = aws_vpc.this.id
  cidr_block              = var.app_subnet_cidr
  availability_zone       = var.public_subnet_az
  map_public_ip_on_launch = false # private

  tags = {
    Name = "${var.name}-app-subnet"
  }
}

########################
# DB subnet (PRIVATE)
########################
resource "aws_subnet" "db" {
  vpc_id                  = aws_vpc.this.id
  cidr_block              = var.db_subnet_cidr
  availability_zone       = var.public_subnet_az
  map_public_ip_on_launch = false # private

  tags = {
    Name = "${var.name}-db-subnet"
  }
}

########################
# Internet gateway
########################
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name = "${var.name}-igw"
  }
}

########################
# Public route table (for web subnet)
########################
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "${var.name}-public-rt"
  }
}

resource "aws_route_table_association" "web_assoc" {
  subnet_id      = aws_subnet.web.id
  route_table_id = aws_route_table.public.id
}

########################
# Private route table (for app + db)
########################
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.this.id

  # only local routes (no internet) by default

  tags = {
    Name = "${var.name}-private-rt"
  }
}

resource "aws_route_table_association" "app_assoc" {
  subnet_id      = aws_subnet.app.id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "db_assoc" {
  subnet_id      = aws_subnet.db.id
  route_table_id = aws_route_table.private.id
}
# Security group for web EC2 – allows SSH (22)
