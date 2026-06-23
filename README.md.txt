AWS Secure VPC Architecture using Terraform

This is my first DevOps project implementing Infrastructure as Code (IaC). I built a complete and secure VPC network on AWS using Terraform, structuring the code into Modules to keep it clean, organized, and reusable for future projects.

How the Network is Designed
- VPC: Created the main isolated network with a custom CIDR block 10.0.0.0/16
- Public Subnet: Dedicated for public-facing resources, attached to an Internet Gateway
- Private Subnet: Isolated layer for backend environments and databases, using a NAT Gateway for secure outbound internet access without exposure to public inbound traffic
- Route Tables: Explicitly configured to route public subnet traffic through the Internet Gateway and private subnet traffic through the NAT Gateway following cloud security best practices

Folder Structure
The project is split into reusable modules rather than a single large file:

aws-secure-vpc-terraform/
- main.tf: Root configuration orchestrating the modules
- variables.tf: Global input variables definition
- terraform.tfvars: Active configuration parameters (Region, CIDR ranges)
- modules/vpc/main.tf: Network resources implementation
- modules/vpc/variables.tf: Local module input variables
- modules/vpc/outputs.tf: Exported variables (VPC ID and Subnet IDs)

How to Run the Project
1. Ensure AWS CLI is configured properly on your local environment.

2. Initialize the working directory and install necessary providers:
./terraform init

3. Preview the infrastructure deployment plan:
./terraform plan

4. Deploy the infrastructure live to your AWS account:
./terraform apply

5. Tear down and clean up resources immediately after use to avoid costs:
./terraform destroy