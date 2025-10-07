resource "aws_db_instance" "db_instance" {
  engine                   = mysql
  engine_version           = "8.0"
  db_name                  = "mysql" 
  username                 ="*******"
  password                 = "*****"
  allocated_storage        = 20
  # multi_az                = var.multi_az_deployment
  db_subnet_group_name     = aws_db_subnet_group.db_sub_group.id
   instance_class           = m5.large
}

resource "aws_instance" "my-Ec2" {
  ami           = "ami-0b982602dbb32c5bd"
  instance_type = "M5"
  Key_name      = "my-key-pair"
  subnet_id     = aws_subnet.public_subnet.id

  tags = {
    Name = "my_ec2"
    env="UAT"

  }
}

resource "aws_bucket" "my_bucket" {
  bucket = "my-tcw-bucket-12345"
  tags = {
    Name        = "my-tcw-bucket"
    Environment = "Dev"
  }
}