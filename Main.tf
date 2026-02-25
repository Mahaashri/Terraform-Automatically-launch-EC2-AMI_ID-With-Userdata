provider "aws" {
  region = "ap-south-1"   
}

resource "aws_instance" "my_ec2" {
  ami           = ""   
  instance_type = "t2.micro"

  key_name = ""   

  security_groups = ["default"]

  user_data = file("userdata.sh")

  tags = {
    Name = "Terraform-EC2"
  }

}

resource "aws_ami_from_instance" "my_ami" {
  name               = "Nginx-AMI"
  source_instance_id = aws_instance.my_ec2.id

  depends_on = [aws_instance.my_ec2]

  tags = {
    Name = "Custom-AMI"
  }

}
