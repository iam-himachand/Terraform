variable "region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "eu-north-1"
  
}

variable "cidr" {
  description = "The CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"    
}
variable "subnets" {
  description = "A map of subnets to create in the VPC"
  type = map(object({
    cidr   = string
    az     = string
    public = bool
  }))
  default = {
    public_subnet_1 = {
      cidr   = "10.0.0.0/24"
      az     = "eu-north-1a"
      public = true
    }
    public_subnet_2 = {
      cidr   = "10.0.1.0/24"
      az     = "eu-north-1b"
      public = true
    }
    private_subnet_1 = {
      cidr   = "10.0.2.0/24"
      az     = "eu-north-1b"
      public = true
    }
  }
}

variable "ami" {
  default = "ami-073130f74f5ffb161"
  description = "The AMI ID to use for the instance"
  type        = string
}
variable "instance_type" {
  default = "t3.micro"
  description = "The instance type to use for the instance"
  type        = string
}
