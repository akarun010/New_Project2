resource "aws_instance" "jenkins_server" {
  ami                         = var.ami
  associate_public_ip_address = true
  vpc_security_group_ids      = [var.security_id]
  subnet_id                   = aws_subnet.jenkins_subnet.id
  instance_type               = var.type
  tags = {
    Name = "jenkins_server"
  }
}

resource "aws_subnet" "jenkins_subnet" {
  cidr_block = var.subnet_cidr
  vpc_id     = var.vpc_id
  tags = {
    Name = "jenkins_subnet"
  }
}