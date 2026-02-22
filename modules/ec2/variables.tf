# Variables to create the Ec2 instance and you can call this module in the main.tf file

variable "ami" {
    description = "The AMI ID to use for the instance"
    type        = string
}
variable "instance_type" {
    description = "The instance type to use for the instance"
    type        = string
}
variable "subnet_id" {
    description = "The subnet ID to launch the instance in"
    type        = string
}

variable "vpc_id" {
    description = "The VPC ID to associate the security group with"
    type        = string
  
}


variable "target_group_arn" {
  type = string
}

