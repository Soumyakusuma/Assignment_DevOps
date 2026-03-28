resource "aws_instance" "tummoc" {
  ami = var.ami_id
  instance_type = var.instance
  subnet_id = aws_subnet.public[0].id
  vpc_security_group_ids = [ aws_security_group.tummoc_sg.id ]
   
  tags = {
    Name= "tummoc"
    environment= "dev"
  }
}

resource "aws_security_group" "tummoc_sg" {
  name        = "tummoc_sg"
  description = "allow ssh, http and https"
  vpc_id = aws_vpc.tummoc.id
  ingress {
    description = "SSH Access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "HTTP Access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "HTTPS Access"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
      create_before_destroy = true
    }

  tags = var.sg-tags
}


