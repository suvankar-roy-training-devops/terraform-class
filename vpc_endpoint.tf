# S3 Gateway Endpoint (for private access to S3)
resource "aws_vpc_endpoint" "s3_endpoint" {
  vpc_id            = aws_vpc.nss_vpc.id
  service_name      = "com.amazonaws.${var.aws_region}.s3"
  vpc_endpoint_type = "Gateway"

  route_table_ids = [
    aws_route_table.public_rt.id,
    aws_route_table.private_rt.id
  ]

  tags = merge(
    var.common_tags,
    {
      Name = "${var.project_name}-s3-endpoint"
    }
  )
}

# DynamoDB Gateway Endpoint
resource "aws_vpc_endpoint" "dynamodb_endpoint" {
  vpc_id            = aws_vpc.nss_vpc.id
  service_name      = "com.amazonaws.${var.aws_region}.dynamodb"
  vpc_endpoint_type = "Gateway"

  route_table_ids = [
    aws_route_table.public_rt.id,
    aws_route_table.private_rt.id
  ]

  tags = merge(
    var.common_tags,
    {
      Name = "${var.project_name}-dynamodb-endpoint"
    }
  )
}

# EC2 Interface Endpoint (for EC2 API access inside VPC)
resource "aws_vpc_endpoint" "ec2_endpoint" {
  vpc_id            = aws_vpc.nss_vpc.id
  service_name      = "com.amazonaws.${var.aws_region}.ec2"
  vpc_endpoint_type = "Interface"

  subnet_ids         = aws_subnet.private_subnets[*].id
  security_group_ids = [aws_security_group.application_sg.id]

  private_dns_enabled = true

  tags = merge(
    var.common_tags,
    {
      Name = "${var.project_name}-ec2-endpoint"
    }
  )
}