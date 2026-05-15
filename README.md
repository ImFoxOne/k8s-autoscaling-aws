# Kubernetes Auto-Scaling on AWS using Terraform ☸️ ☁️

This project demonstrates how to provision AWS infrastructure using Terraform, deploy a lightweight Kubernetes (K3s) cluster, and configure Horizontal Pod Autoscaling (HPA) for a sample web application.

## 🚀 What I Did
1. **Infrastructure as Code (IaC):** Used `Terraform` to automate the creation of an AWS EC2 instance (`t3.micro`) and security groups.
2. **Kubernetes Cluster:** Deployed a single-node `K3s` cluster on the EC2 instance.
3. **Application Deployment:** Wrote YAML manifests (`Deployment` and `Service`) to deploy a web app.
4. **Auto-Scaling (HPA):** Configured Horizontal Pod Autoscaler to automatically scale pods from 1 to 5 based on CPU utilization.
5. **Load Testing:** Generated synthetic traffic using a busybox container to observe real-time scaling.

## 🛠️ Tools Used
* AWS (EC2, VPC, Security Groups)
* Terraform
* Kubernetes (K3s, Kubectl, HPA)
* Linux (Ubuntu)