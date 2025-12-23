
# AWS IAM User Migration & MFA Automation
# 📌 Project Overview

This project demonstrates a real-world AWS IAM automation scenario where IAM users are migrated, onboarded, and secured at scale using Python and Boto3.

The primary goal is to eliminate manual IAM operations in the AWS Console and enforce security best practices, especially mandatory Multi-Factor Authentication (MFA).

In this project, I acted as a Cloud / DevOps Specialist, automating IAM user management for an organization with 100+ users.

# 🚀 Key Features

Bulk IAM user creation from CSV

Role-based access control using IAM Groups

Automatic attachment of AWS-managed policies

Secure temporary password generation

Mandatory MFA enforcement using IAM policies

Error handling and idempotent execution

# 🏗️ Architecture & Flow

Read employee details from a CSV file

Create IAM groups based on roles

Attach least-privilege policies to groups

Create IAM users programmatically

Assign users to appropriate IAM groups

Enforce MFA using a deny-based IAM policy

# 🧰 Tech Stack

AWS IAM (Users, Groups, Policies, MFA)

Python 3

Boto3 (AWS SDK for Python)

CSV (Bulk user input)

# 👥 Role-Based Access Design
Role	IAM Group	Policies
Developer	Developers	ReadOnlyAccess
DB Admin	DBAdmins	AmazonRDSFullAccess, AmazonS3FullAccess
DevOps Engineer	DevOpsAdmins	AdministratorAccess
# 📂 Project Structure
.
├── iam_automation.py        # Main automation script
├── employees.csv            # Input file with user details
├── README.md                # Project documentation
# 📄 Sample CSV Format
Name,Designation
John Doe,Developer
Alice Smith,DB Admin
Bob Johnson,DevOps Engineer
# 🔐 MFA Enforcement Logic

This project uses a deny-based IAM policy:

All AWS actions are denied if MFA is not enabled

Only MFA setup-related actions are allowed without MFA

Ensures MFA compliance by design

This guarantees users cannot access AWS services unless MFA is configured.

# ▶️ How to Run the Project
Prerequisites

AWS Account

IAM permissions to manage users, groups, and policies

Python 3.x installed

AWS credentials configured (aws configure)

Steps
pip install boto3
python iam_automation.py

# ✅ Final Outcome

Automated onboarding for 100+ IAM users

100% MFA compliance achieved

Zero manual AWS Console operations

Improved security, consistency, and scalability

# 📘 Key Learnings

IAM automation is essential at scale

Group-based access simplifies governance

MFA must be enforced at the policy level

Python + Boto3 is powerful for cloud security automation

# 📌 Use Cases

Enterprise IAM onboarding automation

Cloud security compliance enforcement

DevOps / Cloud Engineer portfolio project

Interview-ready real-world IAM example
