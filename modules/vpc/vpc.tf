resource "aws_vpc" "jenkins_vpc" {
  tags = {
    Name = "jenkins_vpc"
  }
  enable_dns_hostnames = true
  enable_dns_support   = true
  cidr_block           = var.vpc_cidr
}

resource "aws_internet_gateway" "jenkins_igw" {
  vpc_id = aws_vpc.jenkins_vpc.id
  tags = {
    Name = "jenkins_igw"
  }
}