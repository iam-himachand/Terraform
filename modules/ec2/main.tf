# Creating the Security group for the Ec2 instance and you can call this module in the main.tf file

resource "aws_security_group" "public_sg" {
  vpc_id = var.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "public_sg"
  }
}

resource "aws_security_group" "private_sg" {
  vpc_id = var.vpc_id

  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
  from_port       = 80
  to_port         = 80
  protocol        = "tcp"
  security_groups = [aws_security_group.public_sg.id]  # ALB SG 
 }

ingress {
  from_port   = 22
  to_port     = 22
  protocol    = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
}

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "private_sg"
  }
}


# Creating the Ec2 instance and you can call this module in the main.tf file

resource "aws_instance" "private_server" {
  ami           = var.ami
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  associate_public_ip_address = true
  key_name = "aws_keypair"

  vpc_security_group_ids = [
    aws_security_group.private_sg.id
  ]
  # Pass the entire script to EC2 for first-boot execution
  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install -y apache2
              systemctl enable apache2
              systemctl start apache2
              echo "<h1>Hello from Terraform</h1>" > /var/www/html/index.html
              EOF


  tags = {
    Name = "private_server"
  }
  
}


resource "aws_lb_target_group_attachment" "app_attach" {
  target_group_arn = var.target_group_arn
  target_id        = aws_instance.private_server.id
  port             = 80
}
