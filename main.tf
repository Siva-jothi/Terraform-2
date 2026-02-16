resource "aws_instance" "mumbai_server" {
  ami = "ami-019715e0d74f695be"
  instance_type = "t3.micro"
 user_data = <<-EOF
#!/bin/bash
sudo apt update -y  
sudo apt install nginx -y
sudo systemctl start nginx
sudo systemctl enable nginx
EOF

  tags = {

  Name = "Mumbai-Server"

}
}

resource "aws_instance" "hyderabad_server" {
  provider = aws.hyderabad
  ami = "ami-02774d409be696d81"
  instance_type = "t3.micro"
  user_data = <<-EOF
  #!/bin/bash
  sudo apt update -y
  sudo apt install nginx -y
  sudo systemctl start nginx
  sudo systemctl enable nginx
EOF
 



tags = {

  Name = "Hyderabad-Server"

}
}

