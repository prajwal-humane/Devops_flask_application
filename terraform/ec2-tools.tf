resource "aws_security_group" "tools_sg" {
  name   = "${var.project}-tools-sg"
  vpc_id = aws_vpc.main.id

  ingress { from_port=22   to_port=22   protocol="tcp" cidr_blocks=["0.0.0.0/0"] }
  ingress { from_port=8080 to_port=8080 protocol="tcp" cidr_blocks=["0.0.0.0/0"] } # Jenkins
  ingress { from_port=9000 to_port=9000 protocol="tcp" cidr_blocks=["0.0.0.0/0"] } # SonarQube
  ingress { from_port=8081 to_port=8081 protocol="tcp" cidr_blocks=["0.0.0.0/0"] } # Nexus

  egress { from_port=0 to_port=0 protocol="-1" cidr_blocks=["0.0.0.0/0"] }
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

resource "aws_instance" "tools" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.tools_instance_type
  subnet_id              = aws_subnet.public_a.id
  vpc_security_group_ids = [aws_security_group.tools_sg.id]
  key_name               = var.key_name
  user_data              = file("${path.module}/userdata/tools.sh")

  tags = { Name = "${var.project}-tools" }
}
