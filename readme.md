
# EC2 + nginx

This project provisions an AWS EC2 instance running an Nginx web server using Terraform. It also attaches an additional EBS volume and follows a modular, reusable structure.

-----

## what it does

When applied, Terraform will

* Create a security group allowing HTTP (80) and SSH (22)
* Launch an EC2 instance
* Install and start Nginx automatically
* Create and attach an EBS volume
* Output the public IP of the instance

After deployment, I can access the web server via:

```
http://<public-ip>
```

-----

## actions CI

This project includes a workflow that:

* Runs `terraform init`, `validate`, and `plan` on pull requests
* Runs `terraform apply` on push to the main branch

-----

## notes to self

* `terraform.tfvars` is ignored and should never be committed
* `.tfstate` files are ignored to prevent leaking infrastructure data
* AWS credentials are handled via environment variables or GitHub Secrets

-----

## improvements

* Mount and use the EBS volume automatically
* Add HTTPS with a certificate
* Configure a custom domain
* Use remote state (S3 + DynamoDB)
* Add multiple environments (dev/staging/prod)

-----

This project demonstrates how to:

* Use Terraform modules
* Provision cloud infrastructure
* Automate server configuration
* Follow secure practices for sharing infrastructure code

-----
