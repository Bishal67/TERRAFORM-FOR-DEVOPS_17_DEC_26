variable "aws_instance_type" {
  default = "t2.micro"
  type    = string
}
variable "aws_default_root_storage_size" {
  default = 10
  type    = number
}
variable "ec2_ami_id" {
  default = "ami-0b987af074c2b722b"
  type    = string
}
variable "env"{
  default = "production"
  type    = string
}
