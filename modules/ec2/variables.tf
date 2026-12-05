variable "subnet_cidr" {
  description = "Subnet Value For VPC"
  type        = string
}

variable "vpc_id" {
  description = "VPC Id"
  type        = string
}

variable "security_id" {
  description = "Security Id"
  type        = string
}

variable "ami" {
  description = "ami Value For Ec2 Instance"
  type        = string
}

variable "type" {
  description = "Instance Type For Ec2 Instance"
  type        = string
}

