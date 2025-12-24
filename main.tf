
resource "aws_instance" "web" {
  ami                    = "ami-0a7cf821b91bcccbc"
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.web_sg.id]

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install docker -y
              systemctl start docker
              systemctl enable docker
              yum install nginx -y
              systemctl start nginx
              EOF

  tags = {
    Name = "terraform-web"
  }
}

# WHY:
# EC2 = compute server
# user_data = first time boot automation
# Docker + Nginx automatically install होतात
# Manual login नको (true DevOps)
----------------------------------------------------
resource "aws_security_group" "web_sg" {
  name = "web-sg"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress{
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# WHY:
# Security Group = virtual firewall
# Only required ports open (SSH + HTTP)
# Production security best practice
