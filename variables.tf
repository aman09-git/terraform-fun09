variable "aws_region" {}
variable "vpc_cidr" {}
variable "vpc_name" {}
variable "key_name" {}
variable "public_cidr_block" {}
variable "private_cidr_block" {}
variable "azs" {}
variable "environment" {}
variable "IGW_name" {}
variable "ingress_value" {
  description = "List of ingress ports to allow"
  type        = list(number)
}
variable "amis" {}
