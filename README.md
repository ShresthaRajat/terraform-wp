# terraform-wp

Terraform and a Bash script that start WordPress on a single AWS EC2 instance. An old learning project,
not suitable for production: it uses Ubuntu 16.04, hard-coded database passwords and SSH open to the
internet, and it needs updating before it will run on current tools: `vpc.tf` sets `enable_classiclink`,
which version 5 of the AWS provider removed, and no provider version is pinned.

## What it creates

- A VPC with one public subnet, internet gateway and route table
- A security group for SSH, HTTP and HTTPS
- A key pair from your public key
- An EC2 instance (`t2.micro` by default) running Apache, MySQL, PHP and WordPress, with an Elastic IP

## Steps

1. Install Terraform and the AWS CLI, and configure the `default` profile.
2. Create an SSH key pair in the repo folder:

   ```bash
   ssh-keygen -t rsa -f Rajat
   ```

   This gives `Rajat` and `Rajat.pub`, the names used in `example.tfvars`. Do not commit them.
3. Edit `example.tfvars` (region, availability zone, key paths).
4. Run:

   ```bash
   terraform init
   terraform plan -var-file=example.tfvars
   terraform apply -var-file=example.tfvars
   ```

5. Open `http://<eip output>`.

## Tear down

```bash
terraform destroy -var-file=example.tfvars
```
