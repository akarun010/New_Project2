resource "aws_security_group" "jenkins_sg" {
    vpc_id = var.vpc_id
    name = "jenkins_sg"
    ingress {
        to_port = 22
        from_port = 22
        description = "SSH"
        protocol = "tcp"
        cidr_blocks = ["10.198.31.73/32"]
    }
    ingress {
        to_port = 80
        from_port = 80
        description = "HTTP"
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    ingress {
        to_port = 443
        from_port = 443
        description = "HTTPS"
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress {
        to_port = 0
        from_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        description = "Allow Tls"
    }
}