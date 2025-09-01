resource "aws_instance" "nss-web-app" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = "t2.micro"
  key_name               = "nss-key"
  availability_zone      = "us-east-1a"
  vpc_security_group_ids = [aws_security_group.application-sg.id]


  tags = {
    Name = "nss-web-app"
  }
}