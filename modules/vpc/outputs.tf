output "MyIGW_id" {
    value = aws_internet_gateway.MyIGW.id
  
}

output "vpc_id" {
    value = aws_vpc.myvpc.id
  
}

output "public_subnet_ids" {
    value = [
        aws_subnet.subnets["public_subnet_1"].id,
        aws_subnet.subnets["public_subnet_2"].id
    ]
}


output "private_subnet_id" {
    value = aws_subnet.subnets["private_subnet_1"].id
}
