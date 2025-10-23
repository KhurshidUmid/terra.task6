variable "vpc_name" {
  description = "The name of the VPC."
  type        = string
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC."
  type        = string
}

variable "public_subnets" {
  description = "A list of objects defining public subnets."
  type = list(object({
    name = string
    az   = string
    cidr = string
  }))
}

variable "igw_name" {
  description = "The name for the Internet Gateway."
  type        = string
}

variable "rt_name" {
  description = "The name for the public Route Table."
  type        = string
}
