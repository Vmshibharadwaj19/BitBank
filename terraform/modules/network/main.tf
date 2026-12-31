
data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_vpc" "bitbank" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "bitbank-vpc"
  }
}

resource "aws_internet_gateway" "bitbank" {
  vpc_id = aws_vpc.bitbank.id

  tags = {
    Name = "bitbank-igw"
  }
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.bitbank.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true

  tags = {
    Name = "bitbank-public-subnet"
    Tier = "public"
  }
}

resource "aws_subnet" "private_db_1" {
  vpc_id            = aws_vpc.bitbank.id
  cidr_block        = var.private_db_subnet_1_cidr
  availability_zone = data.aws_availability_zones.available.names[0]

  tags = {
    Name = "bitbank-private-db-1"
    Tier = "private"
  }
}

resource "aws_subnet" "private_db_2" {
  vpc_id            = aws_vpc.bitbank.id
  cidr_block        = var.private_db_subnet_2_cidr
  availability_zone = data.aws_availability_zones.available.names[1]

  tags = {
    Name = "bitbank-private-db-2"
    Tier = "private"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.bitbank.id

  tags = {
    Name = "bitbank-public-rt"
  }
}

resource "aws_route" "internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.bitbank.id
}

resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.bitbank.id

  tags = {
    Name = "bitbank-private-rt"
  }
}

resource "aws_route_table_association" "private_db_1" {
  subnet_id      = aws_subnet.private_db_1.id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "private_db_2" {
  subnet_id      = aws_subnet.private_db_2.id
  route_table_id = aws_route_table.private.id
}
