variable "region" {
  type = string
  default = "us-east-1"
}

variable "instance_type" {
  type = string
  default = "t3.micro"
}

variable "key" {
  type = string
  default = "maya"
}

variable "tag" {
  type = string
  default = "MayaEc2"
}