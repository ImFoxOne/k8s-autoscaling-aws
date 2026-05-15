provider "aws" {
  region = "us-east-1"
}

resource "aws_security_group" "k8s_sg" {
  name        = "k8s_security_group"
  description = "Allow SSH, HTTP, and K8s NodePort traffic"

  # SSH වලට
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # සාමාන්‍ය Web Traffic වලට
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Kubernetes ඇප්ලිකේෂන් වලට එළියට යන්න ඕන වෙන විශේෂ Ports (NodePort)
  ingress {
    from_port   = 30000
    to_port     = 32767
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

resource "aws_instance" "k8s_server" {
  ami             = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  key_name        = "terraform-key"
  security_groups = [aws_security_group.k8s_sg.name]

  tags = {
    Name = "K8s-AutoScaling-Server"
  }
}

output "server_public_ip" {
  value = aws_instance.k8s_server.public_ip
}