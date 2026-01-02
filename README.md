# AWS Cloud Infrastructure & Monitoring Automation

## Project Overview
This project automates the provisioning of cloud infrastructure on **AWS** using **Terraform** (Infrastructure as Code) and deploys a containerized monitoring stack using **Docker**, **Prometheus**, and **Grafana**.

## Tech Stack
* **Infrastructure:** AWS (EC2, Security Groups), Terraform
* **Containerization:** Docker, Docker Compose
* **Monitoring:** Prometheus (Metrics), Grafana (Visualization)
* **CI/CD:** GitHub Actions (Automated Terraform validation)

## Architecture
1.  **Terraform** provisions a t2.micro EC2 instance.
2.  **Security Groups** are configured to expose ports 9090 (Prometheus) and 3000 (Grafana).
3.  **Bash Scripts** (User Data) automatically install Docker upon server boot.
4.  **Docker Compose** orchestrates the monitoring containers.

## How to Run
1.  Clone the repo.
2.  Navigate to `terraform/` and run `terraform init`.
3.  Run `terraform plan` to view infrastructure changes.
4.  Run `terraform apply` to provision AWS resources.