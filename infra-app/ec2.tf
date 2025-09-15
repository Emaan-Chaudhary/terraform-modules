# Create a key pair
resource "aws_key_pair" "mykey" {
  key_name   = "${var.env}-infra-key"
  public_key = file("${path.module}/terra-key-ec2.pub")

  tags = {
    Environment = var.env
  }
}

# Default VPC (uses default VPC in the account)
resource "aws_default_vpc" "default" {}

# Security Group
resource "aws_security_group" "my-sg" {
  name        = "${var.env}-infra-app-sg"
  description = "this will add by terraform"
  vpc_id      = aws_default_vpc.default.id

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

  ingress {
    from_port   = 8000
    to_port     = 8000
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
    Name = "${var.env}-infra-app-sg"
  }
}

# EC2 instance(s)
resource "aws_instance" "my-ec2" {
  count         = var.instance_count
  depends_on    = [aws_security_group.my-sg, aws_key_pair.mykey]

  ami                    = var.ec2_ami_id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.mykey.key_name
  vpc_security_group_ids = [aws_security_group.my-sg.id]

  user_data = file("${path.module}/install_nginx.sh")

  root_block_device {
    volume_size           = var.env == "prd" ? 20 : 10
    volume_type           = "gp3"
    delete_on_termination = true
  }

  tags = {
    Name        = "${var.env}-infra-ec2-${count.index}"
    Environment = var.env
  }
}
