### Server - 1 

resource "aws_instance" "nss_web_app-1" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  key_name               = "nss-key"
  availability_zone      = var.availability_zones[0]
  subnet_id              = aws_subnet.public_subnets[0].id
  vpc_security_group_ids = [aws_security_group.application-sg.id]

  # Root volume (50 GB, gp3, encrypted with default KMS key)
  root_block_device {
    volume_size = 50
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name = "nss-web-app-1"
  }
}

# Elastic IP for nss_web_app-1
resource "aws_eip" "nss_web_app_1_eip" {
  instance = aws_instance.nss_web_app-1.id
  domain   = "vpc"

  tags = {
    Name = "nss-web-app-1-eip"
  }
}


### Server - 2 

resource "aws_instance" "nss_web_app-2" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.nss_key.key_name
  availability_zone      = var.availability_zones[1]
  subnet_id              = aws_subnet.public_subnets[1].id
  vpc_security_group_ids = [aws_security_group.application-sg.id]

  # Root volume (50 GB, gp3, encrypted with default KMS key)
  root_block_device {
    volume_size = 50
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name = "nss-web-app-2"
  }
}

# Elastic IP for nss_web_app-2
resource "aws_eip" "nss_web_app_2_eip" {
  instance = aws_instance.nss_web_app-2.id
  domain   = "vpc"

  tags = {
    Name = "nss-web-app-2-eip"
  }
}