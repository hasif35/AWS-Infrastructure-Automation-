# Automating AWS Infrastructure Deployment Using Terraform and GitHub Actions

## 1. Project Overview

This project demonstrates the automation of AWS infrastructure deployment using **Terraform (Infrastructure as Code)** and **GitHub Actions (CI/CD)**.

The objective is to provision reusable AWS infrastructure using Terraform modules and automate the deployment process through a GitHub Actions workflow with a manual approval stage.

The project also deploys an Apache web server on an Amazon EC2 instance and makes the application accessible through a public IP address.

### Key Features

- Automated AWS infrastructure provisioning using Terraform.
- Modular Terraform architecture for reusable infrastructure.
- AWS authentication using IAM Access Keys and GitHub Secrets.
- Remote Terraform state management using Amazon S3.
- Automated Terraform formatting, initialization, validation, and planning.
- Terraform plan uploaded as a GitHub Actions artifact.
- Manual approval before infrastructure deployment.
- Automated Terraform apply and output generation.
- Apache web server deployment on EC2.
- Infrastructure validation through GitHub Actions.

---

## 2. Project Architecture

The project follows this deployment architecture:

```text
Developer
    |
    v
GitHub Repository
    |
    v
GitHub Actions Workflow
    |
    v
Configure AWS Credentials
    |
    v
Terraform Format
    |
    v
Terraform Init
    |
    v
Terraform Validate
    |
    v
Terraform Plan
    |
    v
Upload Plan Artifact
    |
    v
Manual Approval
    |
    v
Terraform Apply
    |
    v
AWS Infrastructure
    |
    +----------------------+
    |                      |
    v                      v
   VPC                 Amazon S3
    |
    v
Public Subnets
    |
    v
Internet Gateway
    |
    v
Route Table
    |
    v
Security Group
    |
    v
EC2 Instance
    |
    v
Apache Web Server
    |
    v
Public Application URL
```

---

## 3. AWS Resources Provisioned

The following AWS resources are provisioned using Terraform:

| AWS Resource | Description |
|---|---|
| Amazon VPC | Creates an isolated virtual network. |
| Public Subnets | Provides public network connectivity. |
| Internet Gateway | Enables internet access for the VPC. |
| Route Table | Manages public network routing. |
| Route Table Associations | Associates public subnets with the route table. |
| Security Group | Controls inbound and outbound traffic. |
| Amazon EC2 | Hosts the Apache web server. |
| Elastic IP | Provides a static public IP address. |
| Amazon S3 | Stores application-related data and remote Terraform state. |
| IAM Role | Provides AWS permissions to the EC2 instance. |
| IAM Instance Profile | Associates the IAM role with EC2. |

---

## 4. Technologies Used

| Technology | Purpose |
|---|---|
| AWS | Cloud infrastructure provider |
| Terraform | Infrastructure as Code |
| GitHub | Source code management |
| GitHub Actions | CI/CD automation |
| Amazon EC2 | Compute service |
| Amazon VPC | Network infrastructure |
| Amazon S3 | Storage and remote state |
| IAM | Access and permission management |
| Apache | Web server |
| Linux | Server operating system |
| YAML | GitHub Actions workflow configuration |

---

## 5. Project Directory Structure

The project follows a modular Terraform structure.

```text
my-project-3-aws-terraform-github-actions/
│
├── .github/
│   └── workflows/
│       └── terraform.yml
│
├── modules/
│   ├── networking/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   └── compute/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
│
├── backend.tf
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
├── .gitignore
└── README.md
```

**Note:** The structure above represents the intended project organization. Adjust filenames if your actual repository differs.

---

## 6. Terraform Modules

The project uses reusable Terraform modules to organize infrastructure.

### Networking Module

Location: `modules/networking/`

Responsibilities:

- Create the VPC.
- Create public subnets.
- Create an Internet Gateway.
- Configure public route tables.
- Associate route tables with public subnets.

### Compute Module

Location: `modules/compute/`

Responsibilities:

- Create the EC2 instance.
- Configure the EC2 security group.
- Allocate and associate an Elastic IP.
- Configure the IAM role and instance profile.
- Install and configure the Apache web server.

---

## 7. Remote Terraform State Management

Terraform state is stored remotely in an Amazon S3 bucket.

The backend configuration provides centralized state management and helps prevent concurrent infrastructure modifications.

### Backend Configuration

The project uses:

- S3 bucket: `terraform-state-project03-689217346693`
- State key: `project03/dev/terraform.tfstate`
- AWS region: `ap-south-1`

The S3 backend is used to maintain Terraform state across local and GitHub Actions executions.

State locking protects the state from simultaneous Terraform operations.

---

## 8. GitHub Actions CI/CD Workflow

The project uses GitHub Actions to automate Terraform deployment.

Workflow file:

`.github/workflows/terraform.yml`

### Workflow Execution Steps

1. **Checkout Repository:** Retrieves the project source code.
2. **Setup Terraform:** Installs the required Terraform version.
3. **Configure AWS Credentials:** Authenticates with AWS using GitHub repository secrets.
4. **Terraform Format:** Checks Terraform formatting.
5. **Terraform Init:** Initializes the Terraform working directory and backend.
6. **Terraform Validate:** Validates Terraform configuration.
7. **Terraform Plan:** Generates an execution plan.
8. **Upload Terraform Plan:** Uploads the generated plan as a GitHub Actions artifact.
9. **Manual Approval:** Waits for approval through the GitHub production environment.
10. **Terraform Apply:** Applies the approved Terraform execution plan.
11. **Terraform Outputs:** Displays the provisioned infrastructure outputs.
12. **Infrastructure Validation:** Checks the Terraform state and outputs.

### AWS Authentication

AWS credentials are securely configured through GitHub Actions repository secrets.

The following secrets are configured:

```text
AWS_ACCESS_KEY_ID
AWS_SECRET_ACCESS_KEY
```

The AWS region used is:

```text
ap-south-1
```

Credentials are not stored directly in the Terraform configuration or committed to GitHub.

### Manual Approval

A GitHub Environment named `production` is configured with required reviewers.

The Terraform Apply job waits for the required approval before proceeding with infrastructure deployment.

---

## 9. Deployment Instructions

### Prerequisites

- AWS account.
- IAM user with the required AWS permissions.
- GitHub account and repository.
- Git installed locally.
- Terraform installed.
- AWS credentials configured in GitHub Secrets.

### Step 1: Clone the Repository

```bash
git clone https://github.com/hasif35/AWS-Infrastructure-Automation-.git

cd AWS-Infrastructure-Automation-
```

### Step 2: Initialize Terraform

```bash
terraform init
```

### Step 3: Format Terraform Files

```bash
terraform fmt -recursive
```

### Step 4: Validate Configuration

```bash
terraform validate
```

### Step 5: Generate Terraform Plan

```bash
terraform plan
```

### Step 6: Deploy Infrastructure

```bash
terraform apply
```

Review the proposed changes and confirm when prompted.

### Step 7: View Terraform Outputs

```bash
terraform output
```

### Automated Deployment

Alternatively, push your changes to the main branch to trigger the GitHub Actions workflow.

```bash
git add .

git commit -m "Update Terraform infrastructure"

git push origin main
```

The workflow automatically performs the Terraform deployment stages.

---

## 10. Application Access and Validation

After successful deployment, the Apache web server runs on the EC2 instance.

The application can be accessed using the public IP address or Elastic IP.

### Application URL

```text
http://<YOUR_ELASTIC_IP>
```

### Validation

Verify the following:

- EC2 instance is running.
- Elastic IP is associated with the EC2 instance.
- Security group allows HTTP traffic on port 80.
- Apache web server is running.
- Application page loads successfully through the public IP.
- Terraform outputs display the expected infrastructure information.
- GitHub Actions workflow completes successfully.

---

## 11. Screenshots and Submission Evidence

The following screenshots should be included as project submission evidence.

| No. | Screenshot | Evidence |
|---|---|---|
| 1 | Terraform initialization | Successful `terraform init` |
| 2 | Terraform validation | Successful `terraform validate` |
| 3 | Terraform plan | Infrastructure execution plan |
| 4 | AWS VPC | Created VPC |
| 5 | AWS Subnets | Created public subnets |
| 6 | AWS EC2 | Running EC2 instance |
| 7 | Elastic IP | Associated public IP |
| 8 | Apache Web Server | Working application in browser |
| 9 | GitHub Actions | Successful CI/CD execution |
| 10 | Manual Approval | Approval stage in GitHub Actions |
| 11 | Terraform Outputs | Infrastructure output details |

*Screenshots can be added to a `screenshots/` directory and linked here.*

Example:

```markdown
![Terraform Init](screenshots/terraform-init.png)

![EC2 Instance](screenshots/ec2-instance.png)

![GitHub Actions](screenshots/github-actions.png)

![Apache Web Server](screenshots/apache-web-server.png)
```

---

## 12. Security Best Practices

The following security practices are followed:

- AWS credentials are stored in GitHub Secrets.
- Sensitive credentials are not committed to GitHub.
- Terraform state is maintained in an S3 backend.
- SSH access is restricted using an allowed CIDR block.
- Security groups control inbound and outbound traffic.
- IAM permissions are used to control AWS resource access.
- Terraform state files and sensitive files are excluded through `.gitignore`.

---

## 13. Infrastructure Cleanup

After completing the project demonstration, AWS resources can be removed to avoid unnecessary charges.

Run:

```bash
terraform destroy
```

Review the resources Terraform proposes to destroy before confirming.

**Important:** The remote S3 Terraform state bucket should be retained until the infrastructure cleanup and state management are completed. Do not manually delete the state bucket while Terraform still depends on it.

---

## 14. Project Outcome

Successfully implemented an automated AWS infrastructure deployment solution using Terraform and GitHub Actions.

The project demonstrates:

- Infrastructure provisioning using reusable Terraform modules.
- AWS cloud resource management.
- Remote Terraform state management.
- Automated CI/CD pipeline implementation.
- Secure AWS credential configuration.
- Manual deployment approval.
- Apache web server deployment.
- Infrastructure validation and output management.

This project demonstrates practical knowledge of **AWS, Terraform, Infrastructure as Code, Linux, GitHub Actions, and DevOps automation**.

---

## 15. Author

**Project:** Automating AWS Infrastructure Deployment Using Terraform and GitHub Actions

**GitHub Repository:**  
https://github.com/hasif35/AWS-Infrastructure-Automation-

**Technologies:** AWS | Terraform | GitHub Actions | Linux | Apache | CI/CD


