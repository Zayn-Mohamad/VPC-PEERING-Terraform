## now as for creating the EC2 instances : 

resource "aws_key_pair" "my_key_pair" {
  key_name   = "zayn-ed25519-key"
  public_key = file("~/.ssh/zayn_ed25519.pub")
}

resource "aws_security_group" "ssh_vpcaa_to_vpcbb" {
  name   = "ssh-access-vpcaa-to-vpcbb"
  vpc_id = var.first_vpc_id

  ingress {
    description = "SSH from VPCbb (IPv4)"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.second_vpc_cidr]
  }

  ingress {
    description      = "SSH from VPCbb (IPv6)"
    from_port        = 22
    to_port          = 22
    protocol         = "tcp"
    ipv6_cidr_blocks = [var.second_vpc_cidr_ipv6]
  }
  ingress {
    description = "SSH from my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_public_ip]
  }

  egress {
    description      = "Outbound SSH response to VPCbb (IPv4 + IPv6)"
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = [var.second_vpc_cidr]
    ipv6_cidr_blocks = [var.second_vpc_cidr_ipv6]
  }

  tags = {
    Name = "ssh-access-vpcaa-to-vpcbb"
  }
}


resource "aws_instance" "1st_instance" {
  ami                    = var.ubuntu_ami_id
  instance_type          = t2.micro
  key_name               = aws_key_pair.my_key_pair.key_name
  vpc_security_group_ids = [aws_security_group.ssh_vpcaa_to_vpcbb.id]
  subnet_id              = aws_subnet.private_sub_1_aa.id
  private_dns_name_options {
    hostname_type                        = "resource-name"
    enable_resource_name_dns_a_record    = true
    enable_resource_name_dns_aaaa_record = true

  }
  tags = {
    Name  = "2nd-instance"
    Role  = "peer-lab-ssh"
    Stack = "dual"
  }
}

