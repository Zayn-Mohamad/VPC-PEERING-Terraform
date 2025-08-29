# VPC Peering Lab with Dual-Stack Networking

This Terraform-based lab demonstrates secure VPC peering between two VPCs, each configured with dual-stack networking (IPv4 and IPv6). The project provisions private subnets, EC2 instances, and secure connectivity to validate peering and DNS resolution—all without exposing any public endpoints.

this lab showcases best practices in **cloud security, infrastructure design, and automation**.

---

## Architecture Overview

The infrastructure consists of:

- Two VPCs (`vpc-aa` and `vpc-bb`) with dual-stack support
- Two private subnets per VPC (IPv4 + IPv6 enabled)
- One EC2 instance per VPC for connectivity testing
- A VPC peering connection with proper route propagation
- Security groups allowing **only necessary traffic**
- SSH access between EC2 instances via private DNS-Hostnames


---

#### Project Structure
 >ROOT-DIRECTORY
>
> main.tf
>
> provider.tf
>
> variables files
>
>>VPC-module
>
>>>main.tf
>
>>>variables.tf
>
>>> outputs.tf
>
>>EC2-module
>
>>>1st-EC2.tf
>
>>>2nd-EC2.tf
>
>>>variables.tf
>
>>> key-pair-creation.sh

---

## Modules Breakdown

### `vpc-module`
- Provisions VPC with dual-stack CIDRs
- Creates private subnets with IPv6 support
- Configures route tables and subnet associations

### `ec2-module`
- Launches EC2 instances in private subnets
- Attaches security groups
- Associates SSH key pair

Each module is reusable and parameterized for flexibility across environments.

---

## Features

- [x] Dual-stack networking (IPv4 + IPv6)
- [x] Private-only subnets (no public exposure)
- [x] VPC peering with route table updates
- [x] Modular Terraform codebase
- [x] SSH access between EC2 instances
- [x] DNS resolution across VPCs

---

## Security Considerations

This project emphasizes **secure-by-design** principles:

- **Private Subnets Only**: No public subnets or internet gateways are provisioned.
- **Least-Privilege Security Groups**:
  - EC2 instances can only communicate over SSH (port 22) within the peered VPCs.
  - No inbound access from the internet.
- **No Public IPs**: EC2 instances are launched without public IPs.
- **SSH Key Management**: SSH access is restricted to a **locally generated key pair**.
- **DNS Resolution**: Enabled across VPCs to support hostname-based communication.
- **Route Table Hygiene**: Only necessary routes are added to enable peering traffic.

---


##  Prerequisites

- Terraform `>= 1.5.0`
- AWS CLI configured with appropriate IAM credentials
- SSH key pair generated locally (e.g., `id_rsa`)

---



##  Usage Instructions

1. **Generate SSH Key Pair**
   ```sh
   ssh-keygen -t ed25519 -C "zayn@vpc-peering-lab-github" -f ~/.ssh/zayn_ed25519
   ```

### Why Ed25519?

Ed25519 is a modern elliptic-curve algorithm offering:

-  **Strong security** with resistance to side-channel attacks  
-  **Fast performance** due to efficient computation  
-  **Compact 256-bit key size**, significantly smaller than RSA’s typical 2048 or 4096 bits  
-  Despite fewer bits, it provides **comparable or stronger security** than RSA  
-  Smaller key size enables **faster key generation, signing, and verification**, ideal for cloud-native environments

### Initialize Terraform

```sh
terraform init
```
### Review the Plan

```sh
terraform plan
```

### Apply the Configuration

```sh
terraform apply
```
### Validation & Testing

```sh
ssh -i ~/.ssh/zayn_ed25519 ec2-user@<EC2-A-DNS-hostname>
ping <EC2-B-DNS-hostname>
```
#  VPC Peering Lab Architecture

```mermaid
graph TD
  %% VPC-AA Block
  subgraph vpc-aa["VPC-AA"]
    subnet-aa-1[Private Subnet 1 IPv4 + IPv6]
    subnet-aa-2[Private Subnet 2 IPv4 + IPv6]
    ec2-aa[EC2 Instance A]
    sg-aa[Security Group A<br>Allow SSH from vpc-bb]
    key-aa[SSH Key Pair Ed25519]
    subnet-aa-1 --> ec2-aa
    ec2-aa --> sg-aa
    ec2-aa --> key-aa
  end

  %% VPC-BB Block
  subgraph vpc-bb["VPC-BB"]
    subnet-bb-1[Private Subnet 1 IPv4 + IPv6]
    subnet-bb-2[Private Subnet 2 IPv4 + IPv6]
    ec2-bb[EC2 Instance B]
    sg-bb[Security Group B<br>Allow SSH from vpc-aa]
    key-bb[SSH Key Pair Ed25519]
    subnet-bb-1 --> ec2-bb
    ec2-bb --> sg-bb
    ec2-bb --> key-bb
  end

  %% Peering and Routing
  peering[VPC Peering Connection]
  dns[DNS Resolution Enabled]
  routes[Route Tables Updated]

  vpc-aa --> peering
  vpc-bb --> peering
  peering --> dns
  peering --> routes

  %% SSH Flow
  ec2-aa <-->|SSH over Private DNS| ec2-bb
