# 1. VPC
resource "aws_vpc" "nss_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "nss-vpc"
  }
}

# 2. Internet Gateway
resource "aws_internet_gateway" "nss_igw" {
  vpc_id = aws_vpc.nss_vpc.id

  tags = {
    Name = "nss-igw"
  }
}

# 3. Public Subnets
resource "aws_subnet" "public_subnets" {
  count                   = length(var.public_subnet_cidrs)
  vpc_id                  = aws_vpc.nss_vpc.id
  cidr_block              = var.public_subnet_cidrs[count.index]
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name = "nss-public-subnet-${count.index + 1}"
  }
}

# 4. Private Subnets
resource "aws_subnet" "private_subnets" {
  count             = length(var.private_subnet_cidrs)
  vpc_id            = aws_vpc.nss_vpc.id
  cidr_block        = var.private_subnet_cidrs[count.index]
  availability_zone = var.availability_zones[count.index]

  tags = {
    Name = "nss-private-subnet-${count.index + 1}"
  }
}

# 5. Route Tables
## Public RT
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.nss_vpc.id

  tags = {
    Name = "nss-public-rt"
  }
}

resource "aws_route" "public_internet_access" {
  route_table_id         = aws_route_table.public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.nss_igw.id
}

resource "aws_route_table_association" "public_assoc" {
  count          = length(aws_subnet.public_subnets)
  subnet_id      = aws_subnet.public_subnets[count.index].id
  route_table_id = aws_route_table.public_rt.id
}

## Private RT
resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.nss_vpc.id

  tags = {
    Name = "nss-private-rt"
  }
}

resource "aws_route_table_association" "private_assoc" {
  count          = length(aws_subnet.private_subnets)
  subnet_id      = aws_subnet.private_subnets[count.index].id
  route_table_id = aws_route_table.private_rt.id
}
