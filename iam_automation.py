import boto3
import csv
import random
import string
from botocore.exceptions import ClientError

iam = boto3.client("iam")

# -------------------------------
# Configuration
# -------------------------------
GROUPS = {
    "Developer": {
        "group_name": "Developers",
        "policies": ["arn:aws:iam::aws:policy/ReadOnlyAccess"]
    },
    "DB Admin": {
        "group_name": "DBAdmins",
        "policies": [
            "arn:aws:iam::aws:policy/AmazonRDSFullAccess",
            "arn:aws:iam::aws:policy/AmazonS3FullAccess"
        ]
    },
    "DevOps Engineer": {
        "group_name": "DevOpsAdmins",
        "policies": ["arn:aws:iam::aws:policy/AdministratorAccess"]
    }
}

CSV_FILE = "employees.csv"

# -------------------------------
# Utility Functions
# -------------------------------
def generate_password():
    chars = string.ascii_letters + string.digits + "!@#$%"
    return ''.join(random.choice(chars) for _ in range(12))

# -------------------------------
# Create IAM Groups
# -------------------------------
def create_groups():
    for role, details in GROUPS.items():
        try:
            iam.create_group(GroupName=details["group_name"])
            print(f"Group created: {details['group_name']}")
        except ClientError as e:
            if e.response["Error"]["Code"] != "EntityAlreadyExists":
                raise

        for policy in details["policies"]:
            iam.attach_group_policy(
                GroupName=details["group_name"],
                PolicyArn=policy
            )

# -------------------------------
# Create Users and Assign Groups
# -------------------------------
def create_users():
    with open(CSV_FILE, "r") as file:
        reader = csv.DictReader(file)

        for row in reader:
            username = row["Name"].replace(" ", "").lower()
            designation = row["Designation"]

            password = generate_password()

            try:
                iam.create_user(UserName=username)

                iam.create_login_profile(
                    UserName=username,
                    Password=password,
                    PasswordResetRequired=True
                )

                iam.add_user_to_group(
                    GroupName=GROUPS[designation]["group_name"],
                    UserName=username
                )

                print(f"User created: {username} | Temp Password: {password}")

            except ClientError as e:
                print(f"Error creating user {username}: {e}")

# -------------------------------
# Enforce MFA via IAM Policy
# -------------------------------
def enforce_mfa():
    policy_document = {
        "Version": "2012-10-17",
        "Statement": [
            {
                "Effect": "Deny",
                "NotAction": [
                    "iam:CreateVirtualMFADevice",
                    "iam:EnableMFADevice",
                    "iam:GetUser",
                    "iam:ListMFADevices",
                    "iam:ListVirtualMFADevices",
                    "iam:ResyncMFADevice"
                ],
                "Resource": "*",
                "Condition": {
                    "BoolIfExists": {
                        "aws:MultiFactorAuthPresent": "false"
                    }
                }
            }
        ]
    }

    try:
        iam.create_policy(
            PolicyName="EnforceMFA",
            PolicyDocument=str(policy_document).replace("'", '"')
        )
    except ClientError:
        pass

    for role in GROUPS.values():
        iam.attach_group_policy(
            GroupName=role["group_name"],
            PolicyArn=f"arn:aws:iam::{boto3.client('sts').get_caller_identity()['Account']}:policy/EnforceMFA"
        )

# -------------------------------
# Main Execution
# -------------------------------
if __name__ == "__main__":
    create_groups()
    create_users()
    enforce_mfa()
    print("IAM automation completed successfully.")
