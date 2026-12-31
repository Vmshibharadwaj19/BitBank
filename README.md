# BitBank — Banking Management System 💳🏦

[![Java version](https://img.shields.io/badge/Java-17+-blue)](https://www.oracle.com/java/)  
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.x-green)](https://spring.io/projects/spring-boot)  
[![React](https://img.shields.io/badge/React-18+-cyan)](https://reactjs.org/)  
[![MySQL](https://img.shields.io/badge/MySQL-8+-blue)](https://www.mysql.com/)  

**BitBank** is a full-stack banking management system built with a Spring Boot backend and React frontend. It supports customer and admin roles, secure authentication, real-time transactions, PDF statement generation, and a polished enterprise-style UI.  

---

## 📚 Documentation & Guides  

| Document | Description |
|---------|-------------|
| [PROJECT_DOCUMENTATION.md](./PROJECT_DOCUMENTATION.md) | Full detailed project documentation |
| [API_REFERENCE.md](./API_REFERENCE.md) | Complete API reference — endpoints, request/response formats, error codes |
| [FEATURES_SUMMARY.md](./FEATURES_SUMMARY.md) | Summary of all system and UI features |
| [QUICK_START_GUIDE.md](./QUICK_START_GUIDE.md) | Quick start instructions — setup & run backend + frontend |
| [TROUBLESHOOTING.md](./TROUBLESHOOTING.md) | Common issues & debugging tips |
| [AUTHENTICATION_FIXES.md](./AUTHENTICATION_FIXES.md) | Notes & fixes related to authentication module |
| [CUSTOMER_SERVICE_FIXES.md](./CUSTOMER_SERVICE_FIXES.md) | Fixes and updates in customer service logic |
| [TRANSACTION_FIXES_SUMMARY.md](./TRANSACTION_FIXES_SUMMARY.md) | Transaction logic fixes & improvements |
| [VALIDATION_AND_FIXES_SUMMARY.md](./VALIDATION_AND_FIXES_SUMMARY.md) | Input validation and bug fixes summary |
| [ENTERPRISE_UI_IMPLEMENTATION.md](./ENTERPRISE_UI_IMPLEMENTATION.md) | Implementation details of enterprise-style UI components |
| [ENTERPRISE_UI_SUMMARY.md](./ENTERPRISE_UI_SUMMARY.md) | Summary of UI/UX design decisions and features |
| [FRONTEND_FIXES_SUMMARY.md](./FRONTEND_FIXES_SUMMARY.md) | Frontend fixes and improvements archive |
| [PROFILE_UPDATE_FEATURE_SUMMARY.md](./PROFILE_UPDATE_FEATURE_SUMMARY.md) | Details about profile-update workflow and logic |
| [ADMIN_ROLE_FIX.md](./ADMIN_ROLE_FIX.md) | Notes on admin-role fixes and access control |
| [ADMIN_REDIRECT_DEBUG.md](./ADMIN_REDIRECT_DEBUG.md) | Debug and redirect logic for admin/user roles |
| [START_APPLICATION.md](./START_APPLICATION.md) | Step-by-step instructions to start the application |
| [FINAL_FIXES_SUMMARY.md](./FINAL_FIXES_SUMMARY.md) | Final adjustments and cleanup summary |

---

## 🚀 Quick Start (Backend + Frontend)

```bash
# Backend setup
cd <project-root>
CREATE DATABASE bitbank;
# Update application.properties with your DB credentials
mvn clean install
mvn spring-boot:run
# Backend runs at http://localhost:8080

# Frontend setup
cd frontend
npm install
npm start
# Frontend runs at http://localhost:3000
For full setup instructions, refer to the QUICK_START_GUIDE.md.

🛠 Tech Stack
Backend: Spring Boot 3.x, Java 17+, MySQL, Spring Data JPA, OpenPDF, Maven

Frontend: React 18+, React Router DOM v6, Axios, CSS Modules

Database: MySQL 8.x

Security: Session-based authentication, OTP login, Role-based access

🎯 Key Features
OTP-based login and secure session management

Role-based access control: Customer and Admin

Account management (Savings, Current, Fixed Deposit) with balance tracking & interest rate configuration

Full CRUD for customers and accounts (with business logic and validations)

Deposit / Withdraw / Transfer transactions with validation and atomic updates

Transaction history with pagination

PDF statement generation for accounts

Profile-update workflow: customer requests → admin approval → update

Admin dashboard: view all customers, accounts, transactions, pending profile requests

Enterprise-style UI: polished design, responsiveness, reusable components, error handling, notifications, loading states

See FEATURES_SUMMARY.md for the full list.

📂 Project Structure
bash
Copy code
BitBank/
├── backend/             # Spring Boot application
│   ├── src/main/java/   # Controllers, Services, Repositories, Entities, DTOs
│   ├── resources/       # application.properties, assets
│   └── pom.xml          # Maven configuration
└── frontend/            # React application
    ├── src/
    │   ├── components/  # UI components
    │   ├── context/     # Authentication context
    │   ├── services/    # API call abstractions (Axios)
    │   └── styles/      # CSS Modules
    └── package.json     # npm configuration
📄 License
This project is for educational and demonstration purposes only. See LICENSE for more details (if applicable).

🧰 Contributing & Feedback
Feedback, bug reports, and pull requests are welcome.
Before contributing, please check the open issues and make sure to follow the existing code style and documentation format.

BitBank --- AWS Demo Deployment
A demo banking application deployed on AWS with Terraform, Amazon EC2,
Amazon RDS for MySQL, Spring Boot, React, Nginx, AWS Secrets Manager,
and Systems Manager.
> **Not production-ready:** This is a learning/demo deployment. It
> currently serves HTTP without TLS. The demo authentication/OTP
> implementation is not suitable for real banking or real customer data.
Architecture
``` text
Browser --HTTP:80--> EC2 / Nginx
                       |-- /       -> React files (/var/www/bitbank)
                       `-- /api/*  -> Spring Boot (127.0.0.1:8080)
                                          |
                                          `-> RDS MySQL:3306 (private)
```
Technology
Java 17, Spring Boot 3.3.2, Maven Wrapper
React 18, Create React App
Nginx on Amazon Linux 2023
EC2 `t3.small`, RDS MySQL `db.t3.micro`
Terraform, AWS Secrets Manager, AWS Systems Manager
AWS region: `ap-southeast-2` (Sydney)
Repository structure
``` text
BitBank/
├── src/                         # Spring Boot backend
├── frontend/                    # React frontend
├── pom.xml
├── mvnw
└── terraform/
    ├── bootstrap/
    ├── environments/dev/
    └── modules/
        ├── compute/
        ├── database/
        ├── network/
        └── security/
```
Connect to EC2
From Windows PowerShell:
``` powershell
cd C:\Users\vamsh\Downloads\BitBank\terraform\environments\dev
terraform output
$instanceId = terraform output -raw instance_id
aws ssm start-session --target $instanceId --region ap-southeast-2
```
On EC2, if needed:
``` bash
sudo -iu ec2-user
cd ~/BitBank
```
Build and run backend
``` bash
chmod +x mvnw
./mvnw -DskipTests clean package
sudo mkdir -p /opt/bitbank
sudo cp target/AlllMyKnowl-0.0.1-SNAPSHOT.jar /opt/bitbank/app.jar
sudo chown -R ec2-user:ec2-user /opt/bitbank
```
The systemd unit `/etc/systemd/system/bitbank.service`:
``` ini
[Unit]
Description=BitBank Spring Boot Application
After=network.target

[Service]
User=ec2-user
WorkingDirectory=/opt/bitbank
EnvironmentFile=/etc/bitbank/bitbank.env
Environment=PORT=8080
ExecStart=/usr/bin/java -jar /opt/bitbank/app.jar
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
```
Start/check:
``` bash
sudo systemctl daemon-reload
sudo systemctl enable bitbank
sudo systemctl restart bitbank
sudo systemctl status bitbank --no-pager
sudo journalctl -u bitbank -n 50 --no-pager
```
`/etc/bitbank/bitbank.env` contains `DB_URL`, `DB_USERNAME`, and
`DB_PASSWORD`. Keep it out of Git and restrict it to root (`chmod 600`).
The password is stored in an RDS-managed Secrets Manager secret; the EC2
role is scoped to `secretsmanager:GetSecretValue` on that secret ARN.
Build and publish frontend
The Axios base URL in `frontend/src/config/axiosConfig.js` is an empty
string:
``` javascript
const API_BASE_URL = '';
```
This makes browser requests same-origin. Nginx routes `/api/` to Spring
Boot.
``` bash
cd ~/BitBank/frontend
npm ci
npm run build
sudo mkdir -p /var/www/bitbank
sudo cp -r build/. /var/www/bitbank/
sudo chown -R nginx:nginx /var/www/bitbank
sudo chmod -R 755 /var/www/bitbank
```
During the initial deployment, `npm ci` failed because the lockfile was
out of sync. The lockfile was refreshed with
`npm install --package-lock-only` and then `npm ci` succeeded. Commit
the reviewed lockfile correction to GitHub. Do not blindly run
`npm audit fix --force`; it can introduce breaking changes.
Nginx configuration
Replace only the default `server {}` block inside
`/etc/nginx/nginx.conf` with:
``` nginx
server {
    listen 80 default_server;
    listen [::]:80 default_server;
    server_name _;

    root /var/www/bitbank;
    index index.html;

    location /api/ {
        proxy_pass http://127.0.0.1:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

    location / {
        try_files $uri $uri/ /index.html;
    }
}
```
Validate/restart:
``` bash
sudo nginx -t
sudo systemctl restart nginx
sudo systemctl enable nginx
curl -I http://localhost
```
The `proxy_pass` has no trailing slash so `/api/...` is preserved.
API smoke test
``` bash
curl -i -X POST http://localhost/api/customers \
  -H "Content-Type: application/json" \
  -d '{
    "fullName": "Test User",
    "email": "testuser@example.com",
    "phoneNumber": "9876543210",
    "address": "Hyderabad, Telangana",
    "role": "CUSTOMER"
  }'
```
Use a unique email for each test. The payload assumes the entity accepts
these fields and the role enum contains `CUSTOMER`.
Terraform outputs
``` powershell
terraform output
terraform output -raw public_ip
terraform output -raw instance_id
terraform output -raw rds_endpoint
terraform output -raw db_secret_arn
```
Run from `terraform/environments/dev`. The public IP can change after
instance replacement.
Security notes
Configure HTTPS/TLS before any real use.
Keep EC2 port 8080 private; expose Nginx on 80/443.
Keep RDS private and allow 3306 only from the EC2 security group.
Never commit secrets, `.env` files, or private keys.
The demo OTP/authentication implementation is not production-safe.
RDS uses `skip_final_snapshot = true`; destroying it can delete data
without a final snapshot.
EC2, EBS, RDS, public IPv4, backups, and data transfer can incur AWS
charges.
Remaining work
HTTPS/TLS
GitHub Actions CI/CD
Commit corrected `frontend/package-lock.json`
Fix React lint warnings and run automated tests
Production-grade authentication/authorization review
Monitoring, alerting, and backup/restore validation
For the full walkthrough, see
DEPLOYMENT_GUIDE.md.

# BitBank on AWS --- Complete DevOps Runbook

**Purpose:** Future-reference guide to the BitBank application,
Terraform infrastructure, AWS deployment architecture, CI/CD pipeline,
files, commands, troubleshooting history, and operational checks.

-   Repository: https://github.com/Vmshibharadwaj19/BitBank
-   Branch: `main`
-   Region: `ap-southeast-2` (Sydney)
-   Documented state: 31 December 2026
-   Deployment: reported fully working by the project owner

> **Safety:** This is a learning/demo banking application, not a
> production banking system. Do not use real customer information, real
> financial transactions, or reusable production credentials. The tested
> site is HTTP-only; TLS, production-grade authentication, high
> availability, monitoring, and production recovery are not established
> as complete.

------------------------------------------------------------------------

## 1. Executive overview

BitBank is a full-stack application. The frontend is React 18; the
backend is Java 17 with Spring Boot 3.3.2; the database is MySQL 8 on
Amazon RDS. Terraform provisions AWS infrastructure. GitHub Actions
builds the application and deploys it through S3 and AWS CodeDeploy.
GitHub authenticates to AWS using OIDC, avoiding long-lived AWS access
keys in GitHub.

### Runtime architecture

``` text
Browser
  |
  | HTTP :80
  v
EC2 — Amazon Linux 2023
  |
  +-- Nginx
  |    +-- /       -> React static build: /var/www/bitbank
  |    `-- /api/*  -> http://127.0.0.1:8080
  |
  `-- Spring Boot systemd service: bitbank
           |
           | JDBC / MySQL :3306
           v
       Amazon RDS MySQL (private subnets)
           |
           `-- RDS-managed master credentials in Secrets Manager
```

### Deployment architecture

``` text
git push to main
   |
   v
GitHub Actions (.github/workflows/dev.yml)
   |
   +-- Maven build (Java 17)
   +-- React build (Node 20 / npm)
   +-- create CodeDeploy ZIP
   +-- request GitHub OIDC token
   +-- assume AWS IAM role
   +-- upload ZIP to S3
   `-- create CodeDeploy deployment
              |
              v
       S3 artifact bucket
              |
              v
          CodeDeploy
              |
              v
     EC2 CodeDeploy agent
              |
              +-- read root appspec.yml
              +-- run lifecycle scripts
              +-- copy backend JAR
              +-- copy frontend build
              +-- configure DB environment
              +-- create systemd unit and Nginx config
              `-- restart BitBank and Nginx
```

A successful GitHub Actions run can mean only that the deployment
request was submitted. The current workflow calls `create-deployment`
but does not wait for CodeDeploy to finish. Check the CodeDeploy
deployment status separately.

------------------------------------------------------------------------

## 2. Confirmed AWS inventory

  -------------------------------------------------------------------------------------------------
  Resource                            Current documented setting
  ----------------------------------- -------------------------------------------------------------
  Region                              `ap-southeast-2`

  VPC                                 `10.0.0.0/16`

  Public subnet                       `10.0.1.0/24`

  Private DB subnet 1                 `10.0.11.0/24`

  Private DB subnet 2                 `10.0.12.0/24`

  EC2 Name tag                        `bitbank-server`

  EC2 type                            `t3.small`

  EC2 OS                              Amazon Linux 2023

  EC2 instance ID seen in CodeDeploy  `i-0df7327be1d35884d`
  logs                                

  RDS identifier                      `bitbank-sql`

  RDS engine                          MySQL `8.0.46`

  RDS class                           `db.t3.micro`

  RDS storage                         20 GB gp3, encrypted

  RDS topology                        Single-AZ, private

  Database                            `bitbank`

  DB username                         `bitbankadmin`

  DB port                             `3306`

  RDS endpoint observed               `bitbank-sql.c7ucieik4gm7.ap-southeast-2.rds.amazonaws.com`

  Artifact bucket                     `bitbank-deployment-artifacts-126119523611-ap-southeast-2`

  Terraform state bucket              `bitbank-tfstate-126119523611-ap-southeast-2`

  Terraform state key                 `bitbank/dev/terraform.tfstate`

  CodeDeploy application              `bitbank-application`

  CodeDeploy group                    `bitbank-dev`

  GitHub repository                   `Vmshibharadwaj19/BitBank`

  Deployment branch                   `main`

  GitHub OIDC role                    `bitbank-github-actions-role`

  EC2 instance role                   `bitbank-ec2-role`

  CodeDeploy service role             `bitbank-codedeploy-role`
  -------------------------------------------------------------------------------------------------

IDs and IP addresses can change if resources are replaced. Use Terraform
outputs and AWS APIs for current values.

### Network and security design

-   EC2 is in the public subnet and has a public IP.
-   RDS is private (`publicly_accessible = false`).
-   RDS security group permits TCP 3306 only from the EC2 security
    group.
-   EC2 security group permits inbound TCP 80 and 443 from the internet
    and all outbound traffic.
-   Port 8080 is not opened publicly. Nginx proxies API requests to the
    local Spring Boot listener.
-   The network module has a public route through an Internet Gateway
    and a private route table for DB subnets. No NAT Gateway is defined
    in the described topology.
-   EC2 has an instance profile with SSM, Secrets Manager, and S3
    artifact access.
-   SSH ingress is not defined in the shown security-group module; use
    SSM Session Manager.

### Why these design choices

  Choice                 Reason
  ---------------------- -----------------------------------------------------
  One EC2                Simple learning deployment
  Nginx                  Serves React and reverse-proxies API calls
  systemd                Keeps backend lifecycle under OS service management
  Private RDS            Database is not internet-facing
  Secrets Manager        Credentials are not embedded in application source
  EC2 instance profile   No static AWS keys on the host
  GitHub OIDC            No long-lived AWS keys in GitHub
  S3 artifacts           Versioned deployment revisions
  CodeDeploy in-place    Deploys to the existing EC2 instance
  Terraform S3 backend   Shared state, versioning, S3 lockfile

This is not highly available: one EC2 instance and a Single-AZ RDS
instance are single points of failure.

------------------------------------------------------------------------

## 3. Repository structure

The current repository has the backend at the root under `src/`, not
under a separate `backend/` source folder.

``` text
BitBank/
├── .github/workflows/dev.yml
├── frontend/
│   ├── package.json
│   ├── package-lock.json
│   └── src/
│       ├── config/axiosConfig.js
│       ├── services/apiService.js
│       ├── components/
│       └── context/
├── src/
│   └── main/
│       ├── java/                  # controllers, services, repositories, entities
│       └── resources/application.properties
├── scripts/
│   ├── before_install.sh
│   ├── application_stop.sh
│   ├── after_install.sh
│   └── application_start.sh
├── terraform/
│   ├── bootstrap/main.tf
│   ├── environments/dev/
│   │   ├── backend.tf
│   │   ├── main.tf
│   │   ├── output.tf
│   │   ├── variables.tf
│   │   └── terraform.tfvars
│   └── modules/
│       ├── network/
│       ├── security/
│       ├── database/
│       ├── compute/
│       ├── deployment/
│       └── github-oidc/
├── appspec.yml
├── pom.xml
├── mvnw
├── mvnw.cmd
├── README.md
├── PROJECT_DOCUMENTATION.md
├── API_REFERENCE.md
└── TROUBLESHOOTING.md
```

### Repository layout vs CodeDeploy ZIP layout

The CI workflow stages a separate deployment bundle:

``` text
deployment/
├── appspec.yml
├── backend/app.jar
├── frontend/
│   ├── index.html
│   └── static/...
└── scripts/
    ├── before_install.sh
    ├── application_stop.sh
    ├── after_install.sh
    └── application_start.sh
```

The ZIP must contain those entries at its root, especially
`appspec.yml`. It must not have an extra outer `deployment/` folder. The
workflow achieves this with `cd deployment` before
`zip -r ../bitbank-deployment.zip .`.

------------------------------------------------------------------------

## 4. Terraform design

Terraform has two stages: 1. `terraform/bootstrap` creates the
remote-state S3 bucket. 2. `terraform/environments/dev` configures the
S3 backend and composes the modules.

### 4.1 Provider and version constraint

The dev root declares:

``` hcl
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-2"

  default_tags {
    tags = {
      Project     = "BitBank"
      Environment = "dev"
      ManagedBy   = "Terraform"
    }
  }
}
```

Check the actual installed versions:

``` powershell
terraform version
aws --version
```

### 4.2 Remote backend

File: `terraform/environments/dev/backend.tf`

``` hcl
terraform {
  backend "s3" {
    bucket       = "bitbank-tfstate-126119523611-ap-southeast-2"
    use_lockfile = true
    encrypt      = true
    key          = "bitbank/dev/terraform.tfstate"
    region       = "ap-southeast-2"
  }
}
```

-   `bucket`: remote state bucket.
-   `key`: state object path.
-   `region`: bucket region.
-   `encrypt`: backend state encryption.
-   `use_lockfile`: S3 lockfile for state-operation locking.
-   Bucket versioning is enabled by bootstrap.

Terraform state can contain sensitive values. Protect the state bucket
and never commit state files to Git.

### 4.3 Bootstrap bucket

File: `terraform/bootstrap/main.tf`

Creates the state bucket `bitbank-tfstate-126119523611-ap-southeast-2`,
enables versioning, enables AES256 server-side encryption, and blocks
public access.

Do not delete the state bucket as a cleanup shortcut. It contains the
state mapping Terraform uses to manage real AWS resources.

### 4.4 Network module

File: `terraform/modules/network/main.tf`

Creates: - VPC `10.0.0.0/16` - Internet Gateway - Public subnet
`10.0.1.0/24` - Private DB subnets `10.0.11.0/24` and `10.0.12.0/24` -
Public route table with `0.0.0.0/0` to the Internet Gateway - Private
route table associated with both DB subnets

The first two available Availability Zones are selected using the
`aws_availability_zones` data source. The two subnets satisfy the RDS DB
subnet group requirement; the DB instance is still configured Single-AZ.

### 4.5 Security module

File: `terraform/modules/security/main.tf`

EC2: - TCP 80 from `0.0.0.0/0` - TCP 443 from `0.0.0.0/0` - All outbound

RDS: - TCP 3306 from the EC2 security group only - All outbound

Do not open port 8080 publicly to solve API issues. Browser requests
should reach Nginx, and Nginx should proxy to Spring Boot on loopback.

### 4.6 Database module

File: `terraform/modules/database/main.tf`

Core resource settings:

``` hcl
resource "aws_db_instance" "bitbank" {
  identifier                  = "bitbank-sql"
  engine                      = "mysql"
  engine_version              = "8.0.46"
  instance_class              = "db.t3.micro"
  allocated_storage           = 20
  storage_type                = "gp3"
  db_name                     = var.db_name
  username                    = var.db_username
  manage_master_user_password = true

  vpc_security_group_ids = [var.rds_security_group_id]
  db_subnet_group_name   = aws_db_subnet_group.bitbank.name

  publicly_accessible = false
  multi_az            = false

  storage_encrypted       = true
  backup_retention_period = 1
  skip_final_snapshot     = true
}
```

The DB subnet group uses the two private subnet IDs.

`manage_master_user_password = true` lets RDS manage the master password
and store it in Secrets Manager. The module outputs:

``` hcl
output "rds_endpoint" {
  value = aws_db_instance.bitbank.endpoint
}

output "rds_address" {
  value = aws_db_instance.bitbank.address
}

output "rds_port" {
  value = aws_db_instance.bitbank.port
}

output "db_secret_arn" {
  value = aws_db_instance.bitbank.master_user_secret[0].secret_arn
}
```

The secret observed during troubleshooting contained `username` and
`password`; it did not contain `host` or `port`. The deployment script
therefore supplies the endpoint and port separately.

**Data-loss warning:** `skip_final_snapshot = true` means destroying the
RDS instance can delete its data without a final snapshot. The backup
retention is one day. Preserve data and inspect Terraform plans before
destructive operations.

### 4.7 Compute module

File: `terraform/modules/compute/main.tf`

The module: - Selects the latest Amazon Linux 2023 x86_64 AMI owned by
Amazon. - Creates IAM role `bitbank-ec2-role`. - Attaches
`AmazonSSMManagedInstanceCore`. - Creates an EC2 instance profile. -
Grants `secretsmanager:GetSecretValue` on the specific DB secret ARN. -
Creates EC2 in the public subnet with a public IP. - Uses the EC2
security group. - Uses an encrypted 20 GB gp3 root volume. - Requires
IMDSv2 (`http_tokens = "required"`). - Installs Java 17, Nginx, Ruby,
wget, AWS CLI, and Python 3. - Writes the DB secret ARN to
`/etc/bitbank/db-secret-arn`. - Installs, enables, and starts CodeDeploy
agent.

The EC2 host uses its instance profile for AWS API calls; it does not
need static access keys.

### 4.8 Deployment module

File: `terraform/modules/deployment/main.tf`

Creates: - S3 artifact bucket - Versioning - AES256 default server-side
encryption - Public access block - `BucketOwnerEnforced` ownership
controls - CodeDeploy application `bitbank-application` - CodeDeploy
service role `bitbank-codedeploy-role` - AWS managed `AWSCodeDeployRole`
policy attachment - Deployment group `bitbank-dev` -
`CodeDeployDefault.AllAtOnce` - In-place deployment without traffic
control - EC2 tag selection `Name=bitbank-server` - EC2 role permissions
to read artifact objects from S3

### 4.9 GitHub OIDC module

File: `terraform/modules/github-oidc/main.tf`

Creates role `bitbank-github-actions-role` trusting GitHub's OIDC
provider:

``` hcl
data "aws_iam_openid_connect_provider" "github" {
  url = "https://token.actions.githubusercontent.com"
}
```

The trust condition in the deployed design matches the observed token:

``` hcl
Condition = {
  StringEquals = {
    "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
    "token.actions.githubusercontent.com:sub" = "repo:${var.github_org}/${var.github_repo}:ref:refs/heads/main"
  }
}
```

The actual subject observed in Actions was:

``` text
repo:Vmshibharadwaj19/BitBank:ref:refs/heads/main
```

The role policy grants S3 artifact operations and CodeDeploy actions
including `CreateDeployment`, `RegisterApplicationRevision`,
`GetDeployment`, `GetDeploymentConfig`, `GetApplication`,
`GetDeploymentGroup`, and `GetApplicationRevision`.

GitHub repository secret: - Name: `AWS_ROLE_ARN` - Value: ARN of
`bitbank-github-actions-role`

Do not put the role ARN in plaintext in the workflow and do not add AWS
access keys. OIDC is the authentication mechanism.

------------------------------------------------------------------------

## 5. Application configuration

### 5.1 Backend application properties

File: `src/main/resources/application.properties`

``` properties
spring.application.name=SpringJPA

spring.datasource.url=${DB_URL}
spring.datasource.username=${DB_USERNAME}
spring.datasource.password=${DB_PASSWORD}
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=false
spring.jpa.open-in-view=false

server.port=${PORT:8080}
server.address=0.0.0.0

logging.level.org.springframework.web=INFO
logging.level.org.hibernate.SQL=INFO
```

The password is not stored in this file. systemd reads the environment
variables from `/etc/bitbank/bitbank.env`.

`ddl-auto=update` is convenient for a demo but should not replace
controlled schema migrations in production.

### 5.2 Frontend API URL

The browser must use same-origin API requests:

``` javascript
const API_BASE_URL = '';
```

Then the API service calls `/api/...`. Nginx forwards those requests to
Spring Boot.

A browser-side URL of `http://localhost:8080` would point to the user's
own computer, not EC2. Verify the file before editing:

``` powershell
Get-Content .\frontend\src\config\axiosConfig.js
```

### 5.3 Maven and Java

The current `pom.xml` uses: - Spring Boot parent 3.3.2 - Java 17 -
Spring Web - Spring Data JPA - MySQL Connector/J - Lombok - DevTools -
Spring Boot Test - OpenPDF 1.3.30

CI builds with:

``` bash
chmod +x mvnw
./mvnw -DskipTests clean package
```

`-DskipTests` means tests are skipped; it does not mean they passed. Add
a separate test stage before considering the pipeline quality-gated.

### 5.4 React build

The workflow uses Node 20:

``` bash
npm ci
npm run build
```

`npm ci` installs from `package-lock.json` and fails if it is
inconsistent with `package.json`. During initial setup, the lockfile was
refreshed using `npm install --package-lock-only`, after which `npm ci`
succeeded. Review and commit lockfile changes. Do not blindly run
`npm audit fix --force`, which can introduce breaking dependency
upgrades.

------------------------------------------------------------------------

## 6. CodeDeploy AppSpec and lifecycle scripts

### 6.1 AppSpec

File: `appspec.yml`

``` yaml
version: 0.0
os: linux

files:
  - source: frontend/
    destination: /var/www/bitbank
    overwrite: true

  - source: backend/app.jar
    destination: /opt/bitbank
    overwrite: true

hooks:
  BeforeInstall:
    - location: scripts/before_install.sh
      timeout: 300
      runas: root

  ApplicationStop:
    - location: scripts/application_stop.sh
      timeout: 60
      runas: root

  AfterInstall:
    - location: scripts/after_install.sh
      timeout: 300
      runas: root

  ApplicationStart:
    - location: scripts/application_start.sh
      timeout: 120
      runas: root
```

The `files` section maps: - `frontend/` → `/var/www/bitbank` -
`backend/app.jar` → `/opt/bitbank/app.jar`

The CodeDeploy agent expects `appspec.yml` at the root of the unpacked
ZIP.

### 6.2 BeforeInstall

File: `scripts/before_install.sh`

``` bash
#!/bin/bash
set -e

echo "Preparing BitBank deployment directories..."

mkdir -p /opt/bitbank
mkdir -p /var/www/bitbank

echo "Directories prepared."
```

Creates destination directories.

### 6.3 ApplicationStop

File: `scripts/application_stop.sh`

``` bash
#!/bin/bash
set -e

echo "Stopping BitBank backend..."

if systemctl is-active --quiet bitbank; then
    systemctl stop bitbank
    echo "BitBank stopped."
else
    echo "BitBank is not currently running."
fi
```

Stops the existing backend if active. On first deployment it may not be
running.

### 6.4 AfterInstall --- current working implementation

File: `scripts/after_install.sh`

``` bash
#!/bin/bash
set -euo pipefail

echo "Configuring BitBank backend and frontend..."

SECRET_ARN=$(cat /etc/bitbank/db-secret-arn)
DB_HOST="bitbank-sql.c7ucieik4gm7.ap-southeast-2.rds.amazonaws.com"
DB_PORT="3306"

mkdir -p /etc/bitbank

aws secretsmanager get-secret-value \
    --secret-id "$SECRET_ARN" \
    --query SecretString \
    --output text |
python3 -c '
import json, sys, shlex

secret = json.load(sys.stdin)

print("DB_URL=" + shlex.quote(
    "jdbc:mysql://{}:{}/bitbank".format(
        "'"$DB_HOST"'", "'"$DB_PORT"'"
    )
))
print("DB_USERNAME=" + shlex.quote(secret["username"]))
print("DB_PASSWORD=" + shlex.quote(secret["password"]))
' > /etc/bitbank/bitbank.env

chmod 600 /etc/bitbank/bitbank.env

# Create Spring Boot systemd service
cat > /etc/systemd/system/bitbank.service <<'EOF'
[Unit]
Description=BitBank Spring Boot Application
After=network.target

[Service]
User=root
WorkingDirectory=/opt/bitbank
EnvironmentFile=/etc/bitbank/bitbank.env
ExecStart=/usr/bin/java -jar /opt/bitbank/app.jar
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
EOF

# Configure Nginx
cat > /etc/nginx/conf.d/bitbank.conf <<'EOF'
server {
    listen 80 default_server;
    server_name _;

    root /var/www/bitbank;
    index index.html;

    location / {
        try_files $uri $uri/ /index.html;
    }

    location /api/ {
        proxy_pass http://127.0.0.1:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
EOF

nginx -t
systemctl daemon-reload
systemctl enable bitbank

echo "BitBank installation configuration completed."
```

Detailed behavior: 1. Reads the secret ARN written by EC2 user data. 2.
Sets the RDS endpoint and port. 3. Retrieves the secret using the EC2
instance profile. 4. Parses `username` and `password`. 5. Builds the
JDBC URL and writes three environment variables. 6. Restricts
environment file permissions to root read/write (`600`). 7. Creates the
systemd service unit. 8. Creates the Nginx server configuration. 9.
Validates Nginx. 10. Reloads systemd and enables the BitBank service.

The secret JSON observed during troubleshooting contained `username` and
`password`, not `host` and `port`. Do not assume the endpoint is in the
secret.

**Improvement to consider:** the RDS endpoint and port are hard-coded in
this script even though Terraform exports `rds_endpoint` and `rds_port`.
A future change should pass these values from Terraform into EC2
configuration. Review the Terraform plan before applying such a change.

### 6.5 ApplicationStart

File: `scripts/application_start.sh`

``` bash
#!/bin/bash
set -e

echo "Starting BitBank services..."

systemctl daemon-reload
systemctl enable bitbank
systemctl restart bitbank
systemctl restart nginx

echo "BitBank services started."
```

Reloads systemd, enables and restarts Spring Boot, then restarts Nginx.
The service unit must exist before this hook runs.

------------------------------------------------------------------------

## 7. GitHub Actions workflow

File: `.github/workflows/dev.yml`

``` yaml
name: BitBank CI/CD

on:
  push:
    branches:
      - main
  workflow_dispatch:

permissions:
  id-token: write
  contents: read

env:
  AWS_REGION: ap-southeast-2
  S3_BUCKET: bitbank-deployment-artifacts-126119523611-ap-southeast-2
  CODEDEPLOY_APP: bitbank-application
  CODEDEPLOY_GROUP: bitbank-dev

jobs:
  build-and-deploy:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Set up Java 17
        uses: actions/setup-java@v4
        with:
          distribution: temurin
          java-version: '17'
          cache: maven

      - name: Build Spring Boot backend
        run: |
          chmod +x mvnw
          ./mvnw -DskipTests clean package

      - name: Set up Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20'
          cache: npm
          cache-dependency-path: frontend/package-lock.json

      - name: Build React frontend
        working-directory: frontend
        env:
          CI: "false"
        run: |
          npm ci
          npm run build

      - name: Prepare deployment bundle
        run: |
          mkdir -p deployment/backend deployment/frontend
          cp target/*.jar deployment/backend/app.jar
          cp -r frontend/build/. deployment/frontend/
          cp appspec.yml deployment/
          cp -r scripts deployment/
          chmod +x deployment/scripts/*.sh

      - name: Create deployment archive
        run: |
          cd deployment
          zip -r ../bitbank-deployment.zip .

      - name: Verify GitHub OIDC claims
        uses: actions/github-script@v7
        with:
          script: |
            const token = await core.getIDToken('sts.amazonaws.com');
            const claims = JSON.parse(
              Buffer.from(token.split('.')[1], 'base64url').toString()
            );

            core.info(`issuer: ${claims.iss}`);
            core.info(`sub: ${claims.sub}`);
            core.info(`aud: ${claims.aud}`);
            core.info(`repository: ${claims.repository}`);
            core.info(`repository_id: ${claims.repository_id}`);
            core.info(`repository_owner_id: ${claims.repository_owner_id}`);
            core.info(`ref: ${claims.ref}`);

      - name: Configure AWS credentials using OIDC
        uses: aws-actions/configure-aws-credentials@v4
        with:
          role-to-assume: ${{ secrets.AWS_ROLE_ARN }}
          aws-region: ${{ env.AWS_REGION }}

      - name: Verify AWS identity
        run: aws sts get-caller-identity

      - name: Upload artifact to S3
        run: |
          aws s3 cp bitbank-deployment.zip \
            s3://${S3_BUCKET}/releases/${GITHUB_SHA}.zip

      - name: Deploy with AWS CodeDeploy
        run: |
          aws deploy create-deployment \
            --application-name "$CODEDEPLOY_APP" \
            --deployment-group-name "$CODEDEPLOY_GROUP" \
            --s3-location bucket="$S3_BUCKET",key="releases/${GITHUB_SHA}.zip",bundleType=zip \
            --description "BitBank deployment ${GITHUB_SHA}"
```

### Step-by-step workflow explanation

1.  `checkout`: downloads the commit that triggered the workflow.
2.  Java setup: installs Temurin Java 17 and enables Maven caching.
3.  Maven build: compiles and packages the Spring Boot application.
4.  Node setup: installs Node 20 and caches npm dependencies.
5.  React build: runs `npm ci` and `npm run build`.
6.  Bundle staging: copies the JAR, React build, AppSpec and scripts
    into the required structure.
7.  Archive: creates a ZIP with `appspec.yml` at its root.
8.  OIDC claims: prints selected token claims for trust-policy
    diagnostics. The JWT itself must never be printed.
9.  AWS credentials: exchanges the GitHub OIDC token for temporary AWS
    role credentials.
10. Identity verification: `aws sts get-caller-identity` confirms the
    assumed principal.
11. S3 upload: stores the artifact at `releases/${GITHUB_SHA}.zip`.
12. CodeDeploy: submits a deployment to `bitbank-application` /
    `bitbank-dev`.

### Recommended improvement: make GitHub Actions wait for CodeDeploy

The current workflow does not wait for the deployment result. Replace
the final deployment step with this after testing:

``` yaml
      - name: Deploy and wait for CodeDeploy
        run: |
          DEPLOYMENT_ID=$(aws deploy create-deployment \
            --application-name "$CODEDEPLOY_APP" \
            --deployment-group-name "$CODEDEPLOY_GROUP" \
            --s3-location bucket="$S3_BUCKET",key="releases/${GITHUB_SHA}.zip",bundleType=zip \
            --description "BitBank deployment ${GITHUB_SHA}" \
            --query deploymentId \
            --output text)

          echo "CodeDeploy deployment ID: $DEPLOYMENT_ID"

          aws deploy wait deployment-successful \
            --deployment-id "$DEPLOYMENT_ID"
```

This is a proposed improvement; it is not in the current workflow. It
makes the workflow fail if CodeDeploy does not reach success.

### Optional bundle verification step

Add after archive creation:

``` yaml
      - name: Verify deployment bundle
        run: |
          unzip -l bitbank-deployment.zip
          unzip -Z1 bitbank-deployment.zip | grep -Fx "appspec.yml"
          unzip -Z1 bitbank-deployment.zip | grep -Fx "scripts/after_install.sh"
          unzip -Z1 bitbank-deployment.zip | grep -Fx "backend/app.jar"
```

This catches incorrect filenames and missing bundle files before
uploading to S3.

------------------------------------------------------------------------

## 8. GitHub OIDC troubleshooting

### Why OIDC

GitHub Actions requests a signed token from
`https://token.actions.githubusercontent.com`. AWS IAM checks the
provider, audience, and subject, then STS issues temporary role
credentials. This avoids storing long-lived AWS access keys in GitHub.

The workflow requires:

``` yaml
permissions:
  id-token: write
  contents: read
```

### Actual claims observed in the BitBank workflow

``` text
iss: https://token.actions.githubusercontent.com
sub: repo:Vmshibharadwaj19/BitBank:ref:refs/heads/main
aud: sts.amazonaws.com
repository: Vmshibharadwaj19/BitBank
repository_id: 1113208243
repository_owner_id: 189808659
ref: refs/heads/main
```

The trust policy must match the actual `sub` claim:

``` text
repo:Vmshibharadwaj19/BitBank:ref:refs/heads/main
```

Do not assume an ID-based subject. Inspect the token claims emitted by
the workflow.

### Error: `Not authorized to perform sts:AssumeRoleWithWebIdentity`

Meaning: AWS did not accept the token for the role.

Cause found: the role trust policy's `sub` condition did not match the
live token subject.

Fix: 1. Inspect the `iss`, `aud`, and `sub` claims in Actions. 2.
Confirm the OIDC provider URL. 3. Confirm audience `sts.amazonaws.com`.
4. Match the role trust policy to the exact repository and `main` branch
subject. 5. Re-run the workflow.

Do not broaden trust to every repository or branch just to get past the
error.

### Error: CodeDeploy API access denied after role assumption

OIDC authentication and IAM authorization are different. Successful role
assumption does not mean the role has permission to call CodeDeploy.

The role policy was missing: -
`codedeploy:RegisterApplicationRevision` -
`codedeploy:GetApplicationRevision`

These were added. The role also has the other CodeDeploy read/create
permissions required by the workflow.

### GitHub repository secret

The workflow uses:

``` text
AWS_ROLE_ARN
```

Its value is the IAM role ARN for `bitbank-github-actions-role`. Do not
place AWS keys or the role ARN directly in the workflow YAML.

------------------------------------------------------------------------

## 9. EC2 access and commands

### 9.1 Connect through SSM from Windows PowerShell

``` powershell
cd C:\Users\vamsh\Downloads\BitBank\terraform\environments\dev

$instanceId = terraform output -raw instance_id

aws ssm start-session --target $instanceId --region ap-southeast-2
```

Requirements: - Local AWS CLI identity may call SSM StartSession. - EC2
instance profile includes `AmazonSSMManagedInstanceCore`. - SSM Agent is
running. - Instance can reach Systems Manager endpoints.

### 9.2 Terraform outputs

Run from `terraform/environments/dev`:

``` powershell
terraform output
terraform output -raw instance_id
terraform output -raw public_ip
terraform output -raw public_dns
terraform output -raw rds_endpoint
terraform output -raw db_secret_arn
terraform output -raw github_actions_role_arn
```

### 9.3 Host checks

Run on EC2:

``` bash
cat /etc/os-release
java -version

sudo systemctl status nginx --no-pager
sudo nginx -t

sudo systemctl status codedeploy-agent --no-pager
sudo systemctl status bitbank --no-pager

sudo ss -lntp
curl -I http://localhost
curl -i http://127.0.0.1:8080/

sudo journalctl -u bitbank -n 100 --no-pager
sudo tail -100 /var/log/nginx/error.log
sudo tail -150 /var/log/aws/codedeploy-agent/codedeploy-agent.log
```

A `404` from the backend root path is not conclusive if no controller
maps `/`. Use a known API endpoint or inspect Spring Boot logs.

### 9.4 Service operations

``` bash
sudo systemctl daemon-reload
sudo systemctl enable bitbank
sudo systemctl start bitbank
sudo systemctl restart bitbank
sudo systemctl stop bitbank
sudo systemctl status bitbank --no-pager
sudo journalctl -u bitbank -f
```

Nginx:

``` bash
sudo nginx -t
sudo systemctl reload nginx
sudo systemctl restart nginx
sudo systemctl status nginx --no-pager
```

CodeDeploy agent:

``` bash
sudo systemctl status codedeploy-agent --no-pager
sudo systemctl restart codedeploy-agent
sudo tail -f /var/log/aws/codedeploy-agent/codedeploy-agent.log
```

Prefer fixing files in Git and deploying through CodeDeploy. Manual EC2
edits can be overwritten and create configuration drift.

------------------------------------------------------------------------

## 10. Artifact inspection

The ZIP should contain:

``` text
appspec.yml
backend/app.jar
frontend/index.html
frontend/static/...
scripts/before_install.sh
scripts/application_stop.sh
scripts/after_install.sh
scripts/application_start.sh
```

On Windows, inspect a local ZIP with:

``` powershell
tar -tf .\bitbank-deployment.zip
```

In GitHub Actions, inspect it with:

``` bash
unzip -l bitbank-deployment.zip
unzip -Z1 bitbank-deployment.zip | grep -Fx "appspec.yml"
```

The root-level `appspec.yml` is mandatory. A file named `appsec.yml`, or
a file nested under `deployment/`, will not satisfy CodeDeploy.

------------------------------------------------------------------------

## 11. Troubleshooting history --- exact errors and fixes

### 11.1 OIDC assume-role denied

**Error**

``` text
Not authorized to perform sts:AssumeRoleWithWebIdentity
```

**Cause:** IAM trust policy subject did not match the actual GitHub
token.

**Fix:** inspected token claims and changed the trust condition to:

``` text
repo:Vmshibharadwaj19/BitBank:ref:refs/heads/main
```

**Lesson:** compare the actual token subject with the trust policy. Do
not guess the token format.

### 11.2 CodeDeploy IAM action denied

**Cause:** GitHub Actions role lacked required CodeDeploy permissions.

**Fix:** added `codedeploy:RegisterApplicationRevision` and
`codedeploy:GetApplicationRevision`.

**Lesson:** role assumption (authentication) and API permissions
(authorization) are separate.

### 11.3 Missing AppSpec file

**Deployment:** `d-99CXSP9NM`

**Error**

``` text
The CodeDeploy agent did not find an AppSpec file within the unpacked
revision directory at revision-relative path "appspec.yml".
```

**Cause:** ZIP did not contain a root-level `appspec.yml`.

**Fix:** current workflow copies `appspec.yml` into the staging
directory and runs ZIP creation from inside that directory:

``` bash
cp appspec.yml deployment/
cd deployment
zip -r ../bitbank-deployment.zip .
```

**Lesson:** inspect the ZIP layout itself. The source repository file
existing is not enough.

### 11.4 Secrets Manager `KeyError: 'host'`

**Deployment:** `d-7Z908FANM`

**Error**

``` text
KeyError: 'host'
```

**Cause:** script expected `host`, `port`, `username`, and `password`,
but the RDS-managed secret JSON contained only `username` and
`password`.

**Fix:** define RDS endpoint and port in the script; read only
username/password from the secret.

The resulting JDBC URL was:

``` text
jdbc:mysql://bitbank-sql.c7ucieik4gm7.ap-southeast-2.rds.amazonaws.com:3306/bitbank
```

**Lesson:** inspect the actual JSON schema before indexing keys. Do not
assume the secret includes connection endpoint metadata.

**Security:** do not store the actual secret value in documentation. A
database password was pasted during practice troubleshooting; rotate it
if the environment or credential will be retained or reused.

### 11.5 Missing systemd unit

**Deployment:** `d-6KVI5GBNM`

**Error**

``` text
LifecycleEvent - ApplicationStart
Script - scripts/application_start.sh
Failed to enable unit: Unit file bitbank.service does not exist.
```

**Check**

``` bash
sudo ls -l /etc/systemd/system/bitbank.service
```

It returned `No such file or directory`.

The exact deployed script was inspected:

``` bash
sudo cat /opt/codedeploy-agent/deployment-root/*/d-6KVI5GBNM/deployment-archive/scripts/after_install.sh
```

It ended after writing `/etc/bitbank/bitbank.env`; it did not contain
the commands to create the systemd service or Nginx configuration.

**Root cause:** the deployed `after_install.sh` was incomplete. The hook
succeeded because the commands it contained succeeded, but the required
service unit was never written.

**Fix:** restored the full script with the systemd unit, Nginx
configuration, `nginx -t`, `systemctl daemon-reload`, and
`systemctl enable bitbank`.

**Lesson:** inspect the exact script inside the failed deployment
archive, not just the local file. A successful hook does not prove it
contains every required operation.

### 11.6 Default Nginx welcome page

**Behavior:** EC2 public IP showed the default Nginx welcome page.

**Reason:** Nginx was running, but the React files and custom server
configuration had not yet been deployed successfully.

**Check/fix:** - Confirm ZIP contains `frontend/`. - Confirm AppSpec
maps it to `/var/www/bitbank`. - Confirm `/var/www/bitbank/index.html`
exists. - Confirm `/etc/nginx/conf.d/bitbank.conf` exists. - Run
`sudo nginx -t`. - Restart Nginx.

### 11.7 npm lockfile out of sync

**Issue:** `npm ci` failed because `package-lock.json` was not aligned
with `package.json`.

**Resolution used:**

``` bash
npm install --package-lock-only
npm ci
```

Review and commit the updated lockfile. Avoid blind
`npm audit fix --force`.

### 11.8 GitHub workflow green but CodeDeploy failed

**Reason:** `aws deploy create-deployment` submits the deployment; it
does not wait for completion.

**Lesson:** check CodeDeploy deployment history and lifecycle events.
Add the deployment waiter if GitHub Actions should reflect the final
deployment result.

------------------------------------------------------------------------

## 12. CodeDeploy investigation commands

### Agent log

``` bash
sudo tail -150 /var/log/aws/codedeploy-agent/codedeploy-agent.log
sudo tail -f /var/log/aws/codedeploy-agent/codedeploy-agent.log
```

### Inspect a specific deployment's unpacked revision

Replace `<DEPLOYMENT_ID>`:

``` bash
sudo find /opt/codedeploy-agent/deployment-root \
  -path "*/<DEPLOYMENT_ID>/deployment-archive/*" \
  -maxdepth 10 -type f
```

Inspect AppSpec:

``` bash
sudo cat /opt/codedeploy-agent/deployment-root/*/<DEPLOYMENT_ID>/deployment-archive/appspec.yml
```

Inspect deployed hook:

``` bash
sudo cat /opt/codedeploy-agent/deployment-root/*/<DEPLOYMENT_ID>/deployment-archive/scripts/after_install.sh
```

### AWS CLI

``` bash
aws deploy list-deployments \
  --application-name bitbank-application \
  --deployment-group-name bitbank-dev \
  --region ap-southeast-2
```

``` bash
aws deploy get-deployment \
  --deployment-id <DEPLOYMENT_ID> \
  --region ap-southeast-2
```

``` bash
aws deploy list-deployment-instances \
  --deployment-id <DEPLOYMENT_ID> \
  --region ap-southeast-2
```

``` bash
aws deploy get-deployment-instance \
  --deployment-id <DEPLOYMENT_ID> \
  --instance-id i-0df7327be1d35884d \
  --region ap-southeast-2
```

Only create a manual deployment when deliberately testing outside the
normal workflow. Usually, a push to `main` should trigger deployment.

------------------------------------------------------------------------

## 13. Git commands and safe commit practice

From Windows PowerShell:

``` powershell
cd C:\Users\vamsh\Downloads\BitBank

git status
git diff
git add .
git commit -m "Update BitBank deployment configuration"
git push origin main
git log -1 --oneline
```

Inspect files:

``` powershell
Get-Content .\.github\workflows\dev.yml
Get-Content .\appspec.yml
Get-Content .\scripts\after_install.sh
```

Before pushing: - Do not commit `.env` files or
`/etc/bitbank/bitbank.env`. - Do not commit passwords, access keys,
private keys, tokens, or secret values. - Do not commit Terraform
state. - Keep `.terraform/` out of Git. - Review `git status` and
`git diff`.

Adding state files to `.gitignore` does not remove them from Git
history. Do not rewrite Git history or force-push without a deliberate
backup and review.

------------------------------------------------------------------------

## 14. Terraform operating commands

Run from:

``` powershell
cd C:\Users\vamsh\Downloads\BitBank\terraform\environments\dev
```

Initialize:

``` powershell
terraform init
```

If backend configuration changed, read Terraform's message carefully. It
may recommend one of:

``` powershell
terraform init -migrate-state
```

or:

``` powershell
terraform init -reconfigure
```

`-migrate-state` migrates state. `-reconfigure` reinitializes the
configured backend without migrating the old state. They are not
interchangeable.

Format and validate:

``` powershell
terraform fmt -recursive
terraform validate
```

Plan:

``` powershell
terraform plan -out=tfplan
```

Review for unexpected destroy/replacement operations, especially RDS,
EC2, S3 buckets, IAM trust policies, and security groups.

Apply the reviewed saved plan:

``` powershell
terraform apply tfplan
```

Avoid routine `-auto-approve`. Inspect destructive changes first.

Outputs:

``` powershell
terraform output
terraform output -raw instance_id
terraform output -raw public_ip
terraform output -raw rds_endpoint
terraform output -raw db_secret_arn
terraform output -raw github_actions_role_arn
```

State inspection:

``` powershell
terraform state list
terraform state show <RESOURCE_ADDRESS>
terraform show
```

Do not manually edit the remote state object. Use Terraform commands and
configuration reconciliation.

------------------------------------------------------------------------

## 15. IAM identity separation

There are three distinct IAM identities.

### GitHub Actions role --- `bitbank-github-actions-role`

Purpose: - Trust GitHub OIDC for the BitBank `main` branch. - Upload
artifacts to S3. - Call CodeDeploy APIs.

It should not need DB master credentials.

### EC2 role --- `bitbank-ec2-role`

Purpose: - `AmazonSSMManagedInstanceCore` for SSM. -
`secretsmanager:GetSecretValue` scoped to the RDS secret ARN. - S3 read
access to deployment artifacts.

No static AWS access keys are required on EC2.

### CodeDeploy service role --- `bitbank-codedeploy-role`

Purpose: - Allows CodeDeploy service operations for the deployment
group. - Has the AWS managed `AWSCodeDeployRole` policy attached.

Keep the roles separate. Do not grant the GitHub role DB-secret access
or give the application instance administrator permissions.

------------------------------------------------------------------------

## 16. Post-deployment verification checklist

### GitHub Actions

-   [ ] Workflow triggered from intended commit on `main`.
-   [ ] Java 17 and Maven build succeeded.
-   [ ] Node 20 and React build succeeded.
-   [ ] `npm ci` succeeded.
-   [ ] ZIP created.
-   [ ] ZIP has root `appspec.yml`.
-   [ ] ZIP has `backend/app.jar`.
-   [ ] ZIP has frontend build output.
-   [ ] ZIP has all lifecycle scripts.
-   [ ] OIDC role assumption succeeded.
-   [ ] `aws sts get-caller-identity` shows expected role.
-   [ ] S3 upload succeeded.
-   [ ] CodeDeploy request created.

### CodeDeploy

-   [ ] Correct EC2 target selected.
-   [ ] AppSpec found.
-   [ ] BeforeInstall succeeded.
-   [ ] Install succeeded.
-   [ ] AfterInstall succeeded.
-   [ ] ApplicationStart succeeded.
-   [ ] Overall deployment is `Succeeded`.

### EC2

``` bash
sudo systemctl is-active nginx
sudo systemctl is-active bitbank
sudo systemctl is-active codedeploy-agent
sudo test -f /opt/bitbank/app.jar && echo "JAR exists"
sudo test -f /var/www/bitbank/index.html && echo "Frontend exists"
sudo test -f /etc/systemd/system/bitbank.service && echo "Unit exists"
sudo nginx -t
```

### Application

-   [ ] React page loads from EC2 public URL.
-   [ ] Browser Network tab shows same-origin `/api/...` calls, not
    `localhost`.
-   [ ] Demo login/registration works.
-   [ ] Nginx proxies API requests.
-   [ ] Spring Boot service starts.
-   [ ] Database-backed operations work.
-   [ ] No real customer or financial data is used.

------------------------------------------------------------------------

## 17. Security, reliability, and cost limitations

The system is functioning as a demo, but it is not production-grade.

1.  **HTTP:** TLS is not established as complete. Add a domain and
    certificate before real use.
2.  **OTP:** existing project documentation says OTP is returned in the
    API response rather than sent through a secure channel. Not suitable
    for real users.
3.  **Authentication:** review session cookies, CSRF, CORS,
    authorization, expiry, and secure cookie flags.
4.  **Database identity:** the application currently retrieves
    RDS-managed master credentials. A production application should use
    a dedicated least-privilege DB user.
5.  **Schema changes:** `ddl-auto=update` is not a controlled production
    migration system.
6.  **Tests:** CI uses `-DskipTests`; tests are not gating this
    pipeline.
7.  **Deployment wait:** workflow does not wait for CodeDeploy success.
8.  **Monitoring:** CloudWatch logs, metrics, alarms, and notifications
    are not confirmed as implemented.
9.  **Single EC2:** one instance is a single point of failure.
10. **Single-AZ RDS:** no Multi-AZ database configuration.
11. **Backups:** retention is one day; restore testing is not
    documented.
12. **Final snapshot:** `skip_final_snapshot = true` can lead to data
    loss on destroy.
13. **Root service:** systemd runs the backend as root. Consider a
    dedicated service account.
14. **Hard-coded endpoint:** RDS hostname is hard-coded in
    `after_install.sh`; pass it from Terraform in a future improvement.
15. **No ALB/ASG:** no load balancer or autoscaling group.
16. **No WAF/rate limiting confirmed.**
17. **No penetration test confirmed.**
18. **No real banking use.**

Potential AWS charges: - EC2 `t3.small` - EBS volume - RDS
`db.t3.micro`, storage, and backups - Public IPv4 - S3 storage and
requests - Data transfer - CloudWatch if enabled later - NAT Gateway if
introduced later

Before destroying anything, preserve DB data if needed, inspect the
Terraform plan, and check whether state/artifact buckets are shared.
Never delete the state bucket as a shortcut.

------------------------------------------------------------------------

## 18. Improvement roadmap

These are future tasks, not features confirmed as implemented.

### CI/CD

-   Add ZIP validation.
-   Run Maven tests.
-   Add frontend lint and tests.
-   Capture deployment ID and wait for CodeDeploy success.
-   Publish deployment ID and commit SHA in the workflow summary.

### Configuration

-   Pass RDS endpoint/port from Terraform to EC2.
-   Validate secret keys before writing environment file.
-   Run Spring Boot as a non-root user.
-   Add a CodeDeploy `ValidateService` health check.

### Observability and recovery

-   Ship application logs to CloudWatch.
-   Add EC2 status/CPU/disk/memory monitoring.
-   Add RDS CPU/storage/connection alarms.
-   Add deployment failure notification.
-   Test database restore and application rollback.

### TLS and network

-   Configure domain and TLS.
-   Redirect HTTP to HTTPS.
-   Add security headers.
-   Keep 8080 private.
-   Restrict administrative access.

### Application security

-   Replace demo OTP behavior with secure delivery.
-   Review session/authentication and backend authorization.
-   Add rate limiting.
-   Use a least-privilege DB user.
-   Add dependency and artifact scanning.

### Availability

-   Consider ALB and Auto Scaling Group.
-   Consider blue/green CodeDeploy.
-   Consider Multi-AZ RDS.
-   Define recovery time and recovery point objectives.

------------------------------------------------------------------------

## 19. Quick command reference

### Windows PowerShell

``` powershell
cd C:\Users\vamsh\Downloads\BitBank

git status
git diff
git add .
git commit -m "Describe the change"
git push origin main

cd .\terraform\environments\dev
terraform init
terraform fmt -recursive
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
terraform output
terraform output -raw instance_id
terraform output -raw public_ip
terraform output -raw rds_endpoint
terraform output -raw db_secret_arn
```

Connect:

``` powershell
$instanceId = terraform output -raw instance_id
aws ssm start-session --target $instanceId --region ap-southeast-2
```

### EC2

``` bash
sudo systemctl status nginx --no-pager
sudo systemctl status bitbank --no-pager
sudo systemctl status codedeploy-agent --no-pager

sudo journalctl -u bitbank -n 100 --no-pager
sudo tail -100 /var/log/nginx/error.log
sudo tail -150 /var/log/aws/codedeploy-agent/codedeploy-agent.log

sudo ls -l /opt/bitbank/app.jar
sudo ls -l /var/www/bitbank/index.html
sudo ls -l /etc/systemd/system/bitbank.service
sudo ls -l /etc/bitbank/bitbank.env

sudo nginx -t
sudo systemctl daemon-reload
sudo systemctl restart bitbank
sudo systemctl restart nginx
```

Do not print or share the contents of `/etc/bitbank/bitbank.env`.

------------------------------------------------------------------------

## 20. Mental models for future debugging

### Runtime request path

``` text
Browser
 -> EC2 public IP/DNS :80
 -> Nginx
 -> React static files OR /api reverse proxy
 -> Spring Boot :8080
 -> JDBC
 -> RDS MySQL :3306
```

If React loads but API calls fail: 1. Inspect the browser Network tab.
2. Confirm API URL is same-origin `/api/...`, not `localhost`. 3. Check
Nginx config and error log. 4. Check `bitbank` service status. 5. Read
Spring Boot logs. 6. Confirm the DB environment file exists without
displaying its contents. 7. Check DB availability and the EC2-to-RDS
security-group path.

### Deployment path

``` text
Git push
 -> GitHub Actions
 -> Java build
 -> React build
 -> ZIP
 -> OIDC
 -> STS role assumption
 -> S3 upload
 -> CodeDeploy
 -> EC2 agent
 -> root appspec.yml
 -> lifecycle scripts
 -> files + environment + service configuration
 -> systemd and Nginx restart
```

If deployment fails: 1. Record the deployment ID. 2. Identify the first
failed lifecycle event. 3. Read the agent log. 4. Inspect the exact
deployed AppSpec and script. 5. Fix the source file in Git. 6. Push a
new commit. 7. Verify the new deployment independently.

Do not change several layers at once. Find the first failing stage,
inspect the exact artifact/configuration used there, make one focused
fix, and redeploy.

------------------------------------------------------------------------

## Appendix A --- Deployment IDs from the debugging session

  -----------------------------------------------------------------------
  Deployment                          Failure
  ----------------------------------- -----------------------------------
  `d-99CXSP9NM`                       Root-level `appspec.yml` missing

  `d-7Z908FANM`                       `AfterInstall` failed with
                                      `KeyError: 'host'` because secret
                                      did not contain host

  `d-6KVI5GBNM`                       `AfterInstall` succeeded but
                                      `ApplicationStart` failed because
                                      `bitbank.service` was not created
                                      by the incomplete deployed script
  -----------------------------------------------------------------------

The project owner later reported that everything was working. Add the
next successful deployment ID and date here after checking CodeDeploy
history.

## Appendix B --- Credentials and sensitive data deliberately excluded

This runbook does not contain: - Database password or full secret JSON
values - AWS access keys or secret access keys - Private SSH keys - OIDC
JWTs or session tokens - Unverified public IPs that may have changed

A database password was pasted during practice troubleshooting. Do not
copy it into documentation or Git. Rotate it if the environment or
credential is retained or reused.

## Appendix C --- Source of truth

-   **Application source:** GitHub repository
    `Vmshibharadwaj19/BitBank`, branch `main`.
-   **Infrastructure desired state:** Terraform under `terraform/`.
-   **Current AWS resource identifiers/endpoints:** Terraform outputs
    and AWS console/API.
-   **Actual deployment bundle:** ZIP artifact in the S3 artifact
    bucket.
-   **Actual script used by a failed deployment:** unpacked revision
    under
    `/opt/codedeploy-agent/deployment-root/.../deployment-archive/`.
-   **Runtime state:** systemd, Nginx, Spring Boot logs, and CodeDeploy
    agent logs.

Update this runbook whenever infrastructure, workflow, AppSpec,
deployment scripts, or application configuration changes.


👤 Author
Vmshibharadwaj19 — Full-Stack Developer

