
# Creating the vpc for the infrastructure and you you can call this module in the main.tf file

resource "aws_vpc" "myvpc" {
    cidr_block = var.cidr

    tags = {
        Name = "my_vpc"
    }
}

# Creating the subnets for the vpc and you can customize the cidr blocks as per your
# requirement and call this module in the main.tf file

resource "aws_subnet" "subnets" {
    for_each = var.subnets
    vpc_id = aws_vpc.myvpc.id
    cidr_block = each.value.cidr
    availability_zone = each.value.az
    map_public_ip_on_launch = each.value.public

    tags = {
        Name = each.key
    }
}

# Creating the internet gateway for the vpc and you can call this module in the main.tf file

resource "aws_internet_gateway" "MyIGW" {
    vpc_id = aws_vpc.myvpc.id

    tags = {
        Name = "my_igw"
    }
}

# Creating the route table for the vpc and you can call this module in the main.tf file

resource "aws_route_table" "public_rt" {
    vpc_id = aws_vpc.myvpc.id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.MyIGW.id
    }
    tags = {
        Name = "public_rt"
    }
} 

resource "aws_route_table_association" "public_rta1" {
  subnet_id      = aws_subnet.subnets["public_subnet_1"].id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_rta2" {
  subnet_id      = aws_subnet.subnets["public_subnet_2"].id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_rta3" {
  subnet_id      = aws_subnet.subnets["private_subnet_1"].id
  route_table_id = aws_route_table.public_rt.id
}
