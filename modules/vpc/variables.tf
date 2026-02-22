# variables for creating VPC and subnets

variable "cidr" {
    description = "The CIDR block for the VPC"
    type        = string
}

variable "subnets" {
    description = "A map of subnets to create in the VPC"
    type = map(object({
        cidr   = string
        az     = string
        public = bool
    }))
}
