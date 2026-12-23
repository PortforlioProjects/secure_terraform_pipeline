# Secure Terraform Pipeline

A GitHub Actions pipeline that scans Terraform code on every push.

*Flow:* commit -> terraform validate -> Checkov -> pass or fail

## What it shows
- Checkov flagged an insecure S3 bucket (7 failed checks)
- I fixed it: public access block, encryption, versioning
- I skipped 5 low-risk checks, each with a written reason

## Limitations and next steps
- The pipeline only scans and does not deploy
- A real deployment would use OIDC roles, not stored keys
- Skipped checks need review before production use
- Add a policy that blocks merging when the scan fails

## Screenshots
Before Evidence

<img width="1573" height="935" alt="image" src="https://github.com/user-attachments/assets/7cd80fda-35b4-4ebb-895d-08cd8b0b6c6b" />
<img width="1903" height="974" alt="image" src="https://github.com/user-attachments/assets/0c3f15f3-7ed8-4c0d-af1d-9e9af66b90b7" />

After fixing

<img width="837" height="1041" alt="image" src="https://github.com/user-attachments/assets/81abc332-550b-4521-ae74-d2ec7d7e3a4a" />
<img width="1896" height="953" alt="image" src="https://github.com/user-attachments/assets/4f7b79c9-b0a5-424d-977f-e1038cd19c03" />

## Pull request gate
master is protected. Changes need a pull request, and the scan check must pass before merging. I tested it by removing
bucket versioning: the check failed and merging was blocked. Restoring it turned the check green and allowed the merge.

##Set up Rules
<img width="1852" height="976" alt="image" src="https://github.com/user-attachments/assets/50255a9f-5e50-48a6-a51b-e43c6f260768" />
<img width="1832" height="1005" alt="image" src="https://github.com/user-attachments/assets/3b8aca64-16ae-40a5-9e06-0ada13cac0cd" />
<img width="1906" height="931" alt="image" src="https://github.com/user-attachments/assets/3aa59e7f-7799-44d7-815d-e53c82365795" />

PR = https://github.com/PortforlioProjects/secure_terraform_pipeline/pull/1

##Removing versioning - as Pull Request (No direct commit allowed)

<img width="1711" height="911" alt="image" src="https://github.com/user-attachments/assets/81a5e4cb-9665-4a93-9b90-0f4f3b0edaca" />

##PR fails for insecure terraform configuration

<img width="1515" height="917" alt="image" src="https://github.com/user-attachments/assets/ea7ca8cf-4a44-42fc-b920-01ae862aca37" />

##Security check - failed for insecure terraform

<img width="1538" height="308" alt="image" src="https://github.com/user-attachments/assets/ee741580-0959-4f07-b1dc-0f58bb974ae5" />

Add versioning code back in - to make the terraform secure
<img width="1409" height="895" alt="image" src="https://github.com/user-attachments/assets/bd41a743-9b86-4ee7-bf7a-77e943796d73" />
<img width="1382" height="859" alt="image" src="https://github.com/user-attachments/assets/c0216f75-faab-4b64-8cdf-24d2d759a431" />

##Security Checks - with secure terraform 
<img width="1798" height="370" alt="image" src="https://github.com/user-attachments/assets/33c2ef7b-16e7-421d-bfe6-60df35b2922c" />

## Pull Request merged
<img width="1452" height="847" alt="image" src="https://github.com/user-attachments/assets/0efeb25e-fb06-42b5-95dc-487d5d50ee9b" />
