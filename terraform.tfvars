aws_region         = "us-east-1"
vpc_cidr           = "172.16.0.0/16"
vpc_name           = "Dream-VPC"
key_name           = "secops-key"
azs                = ["us-east-1a", "us-east-1b", "us-east-1c"]
public_cidr_block  = ["172.16.1.0/24", "172.16.2.0/24", "172.16.3.0/24"]
private_cidr_block = ["172.16.10.0/24", "172.16.20.0/24", "172.16.30.0/24"]
environment        = "dev"
IGW_name           = "Dream-IGW"
ingress_value      = [80, 22, 443, 8080, 8443, 3306]
amis = {
  us-east-1 = "ami-05cf1e9f73fbad2e2"
  us-east-2 = "ami-0f11d9bbfa7a8130e"
}
