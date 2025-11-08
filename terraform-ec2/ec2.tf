resource "aws_key_pair" "my_key_pair" {
  key_name   = "my-terraform-key"
  public_key = file("~/.ssh/id_rsa.pub")
}

resource "aws_instance" "my_instance" {
  ami           = "ami-000001"
  instance_type = "t3.micro"
  key_name      = aws_key_pair.my_key_pair.key_name

  tags = {
    Name        = "My-NextJS-Instance"
    Environment = "development"
  }
}

output "instance_id" {
  value = aws_instance.my_instance.id
}

output "instance_public_ip" {
  value = aws_instance.my_instance.public_ip
}
