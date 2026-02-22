# Creating Variables for the ALB module and you can call this module in the main.tf file

variable "vpc_id" {
    description = "The VPC ID to associate the ALB with"
    type        = string
}

# Variable to use the security group IDs from the EC2 module and you can call this module in the main.tf file

variable "public_sg_id" {
  type = string
}


# variable "subnet_ids" {
#     description = "The subnet IDs to associate the ALB with"
#     type        = list(string)
# }

variable "public_subnet_ids" {
    description = "The subnet IDs to associate the ALB with"
    type        = list(string)
  
}
