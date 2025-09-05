resource "aws_key_pair" "nss_key" {
  key_name   = var.key_name
  public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMH4EPwX3TK12Nb3H898sjQvUOlHowhAsFjhtx00zAE8 webskitters@DESKTOP-TAPJT64"
}