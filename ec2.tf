# key pair login
resource "aws_key_pair" "my_key" {
  key_name   = "my-key"
  public_key = file("terra-key-ec2.pub")
}

#VPC and SECURITY GROUP
resource "aws_default_vpc" "default" {
  tags = {
    Name = "Default VPC"
  }
}

resource "aws_security_group" "my_security_group" {
  name        = "Automate-SG"
  description = "This is Allow SSH and HTTP traffic"
  vpc_id      = aws_default_vpc.default.id #interpolation syntax to get the default vpc id

  #inbound rule to allow SSH traffic
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow SSH traffic"
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTP traffic"
  }
  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTPS traffic"
  }
  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTP traffic on port 8000"
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound traffic"
  }
  tags = {
    Name = "Automate-SG"
  }

}

resource "aws_instance" "my_ec2_instance" {
  ami             = var.ec2_ami_id # Amazon Linux 2 AMI (HVM), SSD Volume Type
  instance_type   = var.aws_instance_type
  key_name        = aws_key_pair.my_key.key_name
  security_groups = [aws_security_group.my_security_group.name]

  user_data = file("install_nginx.sh")

  root_block_device {
    volume_size = var.env == "production" ? 20 : var.aws_default_root_storage_size
    volume_type = "gp3"
  }

  tags = {
    Name = "MyEC2Instance"
  }
}

resource "aws_instance" "my_ec2_instance2" {
  /*count           = 3  # meta argument to create multiple instances*/
  for_each          = tomap({
    "Bishal_automate_micro" = "t2.micro",
    "Bishal_automate_medium" = "t2.medium",
  })  #meta argument to create multiple instances using for_each
depends_on = [ aws_security_group.my_security_group, aws_key_pair.my_key ]

  ami             = var.ec2_ami_id # Amazon Linux 2 AMI (HVM), SSD Volume Type
  instance_type   = each.value
  key_name        = aws_key_pair.my_key.key_name
  security_groups = [aws_security_group.my_security_group.name]

  user_data = file("install_nginx.sh")

  root_block_device {
    volume_size = var.env == "production" ? 20 : var.aws_default_root_storage_size
    volume_type = "gp3"
  }

  tags = {
    Name = each.key
  }
}