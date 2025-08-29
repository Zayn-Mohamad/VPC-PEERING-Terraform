
variable "first_vpc_cidr" {
  type        = string
  description = "the CIDR block of the first VPC"
}

variable "first_subnet_aa" {
  type        = string
  description = "the CIDR block of the first subnet for the first VPC"
}


variable "second_subnet_aa" {
  type        = string
  description = "the CIDR block of the second subnet for the first VPC"
}

variable "second_vpc_cidr" {
  type        = string
  description = "the CIDR block of the first VPC"
}


variable "first_subnet_bb" {
  type        = string
  description = "the CIDR block of the first subnet for the first VPC"
}



variable "second_subnet_bb" {
  type        = string
  description = "the CIDR block of the second subnet for the first VPC"
}

#######
variable "first_vpc_cidr_ipv6" {
  type        = string
  description = "the IPV6 CIDR block of the first VPC"
}

variable "first_vpc_id" {
  type        = string
  description = "the ID of the first VPC"
}

variable "second_vpc_cidr_ipv6" {
  type        = string
  description = "the IPV6 CIDR of the second VPC"
}

variable "second_vpc_id" {
  type        = string
  description = "the ID of the second VPC"
}
#######

variable "ubuntu_ami_id" {
  type        = string
  description = "AMI ID for Ubunut 22.04 in us-east-2"
  default     = "ami-0d1b5a8c13042c939"
}

variable "my_public_ip" {
  type = string
}
