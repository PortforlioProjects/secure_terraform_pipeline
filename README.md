# Secure Terraform Pipeline

A GitHub Actions pipeline that scans Terraform code on every push.

*Flow:* commit -> terraform validate -> Checkov -> Gitleaks -> pass or fail

## What it shows
- Checkov flagged an insecure S3 bucket (7 failed checks)
- I fixed it: public access block, encryption, versioning
- I skipped 5 low-risk checks, each with a written reason
- Gitleaks scans history for leaked secrets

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
