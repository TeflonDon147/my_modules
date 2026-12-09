variable "region" {
  type = string
  #default = "us-east-1"
}

variable "instance_type" {
  type = string
  #default = "t3.micro"

}

variable "key_pair" {
  type = string
  #default = "maya"
}

variable "tag" {
  type = string
  #default = "maya"

}

variable "cidr_block" {
  type = string
  #default = "10.0.0.0/16"

}

variable "ingress" {
  type = list(number)
  #default = [ 23, 80, 8080, 443, 22 ]

}

variable "egress" {
  type    = list(number)
  #default = [0]
}

variable "rt_cidr_block" {
  type = string
  #default = "0.0.0.0/0"

}