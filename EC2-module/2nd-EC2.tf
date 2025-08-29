
resource "aws_security_group" "ssh_vpcbb_to_vpcaa" {
  name   = "ssh-access-vpcbb-to-vpcaa"
  vpc_id = var.second_vpc_id

  ingress {
    description = "SSH from VPCaa (IPv4)"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.first_vpc_cidr]
  }

  ingress {
    description      = "SSH from VPCaa (IPv6)"
    from_port        = 22
    to_port          = 22
    protocol         = "tcp"
    ipv6_cidr_blocks = [var.first_vpc_cidr_ipv6]
  }
  ingress {
    description = "SSH from my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_public_ip]
  }

  egress {
    description      = "Outbound SSH response to VPCaa (IPv4 + IPv6)"
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = [var.first_vpc_cidr]
    ipv6_cidr_blocks = [var.first_vpc_cidr_ipv6]
  }

  tags = {
    Name = "ssh-access-vpcbb-to-vpcaa"
  }
}

resource "aws_instance" "2nd_instance" {
  ami                    = var.ubuntu_ami_id
  instance_type          = "t2.micro"
  key_name               = aws_key_pair.my_key_pair.key_name
  subnet_id              = aws_subnet.private_sub_1_bb.id
  vpc_security_group_ids = [aws_security_group.ssh_vpcbb_to_vpcaa.id]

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
