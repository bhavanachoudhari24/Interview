################### Create VPC ########################
resource "aws_vpc" "myVPC" {
    cidr_block ="10.0.0.0/16"
    tags ={
        Name="My_VPC"
    }
}
################### Create Internet Gateway ########################
resource "aws_internet_gateway" "Igw"{
    vpc_id= aws_vpc.myVPC.id
    tags ={
        Name= "Internet_Gateway "
    }
}
################### Create Public Subnet ########################
resource "aws_subnet" "public_subnet" {
    vpc_id=aws_vpc.myVPC.id
    cidr_block="10.0.0.0/24"
    availability_zone="ap-south-1a"
    map_public_ip_on_launch= true
    tags={
        Name="public_subnet"
    }
}
################### Create Private Subnet ########################
resource "aws_subnet" "private_subnet" {
    vpc_id=aws_vpc.myVPC.id
    cidr_block="10.10.5.0/24"
    availability_zone="ap-south-1a"
    map_public_ip_on_launch= false
    tags ={
        Name= "private_subnet"
    }
}
################### Create route table ########################
resource "aws_route_table" "public_route_table" {
    vpc_id=aws_vpc.myVPC.id
    tags={
        Name="public_route_table"
    }
}
resource "aws_route" "public_internet_gateway" {
    route_table_id=aws_route_table.public_route_table.id
    gateway_id=aws_internet_gateway.Igw.id
}
################### Create route table ########################
resource "aws_route_table" "private_route_table" {
    vpc_id=aws_vpc.myVPC.id
    tags ={
        Name="Private_route_table"
    }
}
################### route table associations ########################
resource "aws_route_table_association" "public_route_table_association" {
    subnet_id=aws_subnet.public_subnet.id
    route_table_id= aws_route_table.public_route_table.id
}
resource "aws_route_table_association" "private_route_table_association"{
    subnet_id=aws_subnet.private_subnet.id
    route_table_id=aws_route_table.private_route_table.id
}
################### Security Group #####################################
resource "aws_security_group" "sg" {
    name = "tcw_security_group"
    vpc_id= aws_vpc.myVPC.id
    ingress= [
        {
            from_port= 3366
            to_port= 3366
            protocol="TCP"
            cidr_blocks=["0.0.0.0/0"]
        }
    ]
    egress= [
        {
            from_port= 0
            to_port= 0
            protocol="-1"
            cidr_blocks=["0.0.0.0/0"]
        }
    ]
    tags={
        Name="tcw_security_group"
    }
}
