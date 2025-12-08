variable "instance_type" {
  type    = string
  default = "t2.micro"
}

variable "subnet_id" {
  type = string
}

variable "instance_name" {
  type = string
}

variable "instance_count" {
  type    = number
  default = 1
}