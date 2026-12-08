variable "region" {
  type = string

}

variable "instance_type" {
  type = string

}

variable "key_pair" {
  type = string
}

variable "tag" {
  type = string

}

variable "cidr_block" {
  type = string

}

variable "ingress" {
  type = list(number)

}

variable "egress" {
  type    = list(number)
  default = [0]
}

variable "rt_cidr_block" {
  type = string

}