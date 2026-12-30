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

👤 Author
Vmshibharadwaj19 — Full-Stack Developer

