resource "aws_vpc" "name" {
    cidr_block = "10.0.0.0/16"
    tags = {
      Name = "test_vpp"
    }
  
}


resource "aws_subnet" "name2" {
    vpc_id = aws_vpc.name.id
    cidr_block = "10.0.0.0/24"
    tags = {
      Name = "mysubnet1"
    }
  
}

resource "aws_instance" "dev" {
    ami = "ami-0f88e80871fd81e91"
    instance_type = "t2.micro"
    tags = {
      Name = "nitnit"
    }
}
