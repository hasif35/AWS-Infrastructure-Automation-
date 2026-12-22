variable "environment" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "ami_id" {
  type    = string
  default = ""
}

variable "vpc_id" {
  type = string
}

variable "subnet_id" {
  type = string
}
