 AWS Multi-Region Terraform Project (Ubuntu EC2 + VPC)

This project provisions AWS infrastructure using Terraform following Infrastructure as Code (IaC) principles.  
It includes a fully working Ubuntu EC2 server deployed inside a custom VPC and reachable over the internet.

---

## 🏗 Architecture
VPC (10.0.0.0/16)
|
└── Public Subnet (10.0.1.0/24)
|
└── Internet Gateway
|
└── Route Table (0.0.0.0/0 → IGW)
|
└── EC2 Instance (Ubuntu)
|
├─ Port 22 → SSH
└─ Port 80 → HTTP (Nginx)
---


