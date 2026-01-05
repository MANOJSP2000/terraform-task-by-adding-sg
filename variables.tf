variable "region" {}
variable "vpc_id" {}
variable "public_subnet_id" {}
variable "private_subnet_id" {}
variable "alb_subnets" {
  type = list(string)
}
