vpc_name = "cmtr-xv69vdlr-01-vpc"
vpc_cidr = "10.10.0.0/16"

igw_name = "cmtr-xv69vdlr-01-igw"
rt_name  = "cmtr-xv69vdlr-01-rt"

public_subnets = [
  {
    name = "cmtr-xv69vdlr-01-subnet-public-a"
    az   = "us-east-1a"
    cidr = "10.10.1.0/24"
  },
  {
    name = "cmtr-xv69vdlr-01-subnet-public-b"
    az   = "us-east-1b"
    cidr = "10.10.3.0/24"
  },
  {
    name = "cmtr-xv69vdlr-01-subnet-public-c"
    az   = "us-east-1c"
    cidr = "10.10.5.0/24"
  }
]
