# Project name
variable "project_name" {
  description = "Project Name"
  type        = string
}

# AWS region
variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
}

# VPC
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

# Public Subnets
variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets"
  type        = list(string)
}

# Private Subnets
variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets"
  type        = list(string)
}

# Availability Zones
variable "availability_zones" {
  description = "Availability zones to use"
  type        = list(string)
}

# EC2 instance type
variable "instance_type" {
  description = "Type of EC2 instance"
  type        = string
}

# Key pair name
variable "key_name" {
  description = "Name of the existing AWS Key Pair to use for SSH access"
  type        = string
}


# EBS Volume size
variable "ebs_volume_size" {
  description = "Size of EBS Volume"
  type        = number
}

# Volume Type 
variable "volume_type" {
  description = "Volume Type"
  type        = string
}

# Common tags for all resources
variable "common_tags" {
  description = "A map of common tags to apply to all resources"
  type        = map(string)
  default     = {}
}