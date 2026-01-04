

# Udagram – Infrastructure as Code Deployment

This project provisions the complete backend infrastructure for the **Udagram web application** using **AWS CloudFormation**.  
All resources are created programmatically to ensure consistency, repeatability, and high availability.

---

## Project Overview

The objective of this project is to deploy a scalable and highly available web application environment using Infrastructure as Code (IaC).  
The infrastructure is defined using CloudFormation templates and deployed entirely through the AWS CLI.

The application servers run in **private subnets** and are exposed to the internet only through an **Application Load Balancer**, following AWS security best practices.

---

## Architecture Summary

The deployment includes the following AWS resources:

- Virtual Private Cloud (VPC)
- Two public subnets across different Availability Zones
- Two private subnets across different Availability Zones
- Internet Gateway and NAT Gateways
- Application Load Balancer (ALB)
- Auto Scaling Group with EC2 instances (t2.micro)
- Amazon S3 bucket for static website content

A custom **health check endpoint** is configured for the load balancer to monitor instance availability.

---

## Deployment Instructions

# 1. Create the Network Stack

aws cloudformation create-stack --stack-name udagram-network --template-body file://network.yml --parameters file://network-parameters.json --region us-east-1


# 2. Create the Application Stack
aws cloudformation create-stack --stack-name udagram-app --template-body file://udagram.yml --parameters file://udagram-parameters.json --capabilities CAPABILITY_NAMED_IAM --region us-east-1

# 3. Upload Static Website Content to S3
aws s3 cp index.html s3://udagram-udagram-assets/index.html
----

# ** Application Access **
http://udagra-udagr-xpiextepwkm2-654279078.us-east-1.elb.amazonaws.com/


----

# Delete Application Stack 
aws cloudformation delete-stack --stack-name udagram-app --region us-east-1

# Delete Network Stack
aws cloudformation delete-stack --stack-name udagram-network --region us-east-1

---







