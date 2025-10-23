# Create the Virtual Private Cloud (VPC)
resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = var.vpc_name
  }
}

# Create the Public Subnets using for_each
resource "aws_subnet" "public" {
  # Create a map from the list for for_each, using the subnet name as the key
  for_each = { for subnet in var.public_subnets : subnet.name => subnet }

  vpc_id                  = aws_vpc.main.id
  cidr_block              = each.value.cidr
  availability_zone       = each.value.az
  map_public_ip_on_launch = true # Makes it a public subnet

  tags = {
    Name = each.value.name
  }
}

# Create the Internet Gateway (IGW)
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = var.igw_name
  }
}

# Create the Public Route Table
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = var.rt_name
  }
}

# Create the route for internet-bound traffic
resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.main.id

  # Ensure this route is created only after the IGW is attached to the VPC
  depends_on = [aws_internet_gateway.main]
}

# Associate the public subnets with the public route table
resource "aws_route_table_association" "public" {
  # Iterate over the map of subnets created by the aws_subnet resource
  for_each = aws_subnet.public

  subnet_id      = each.value.id
  route_table_id = aws_route_table.public.id
}
