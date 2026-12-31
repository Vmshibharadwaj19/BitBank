
#!/bin/bash
set -euo pipefail

echo "Configuring BitBank backend and frontend..."

# Read the Secrets Manager ARN configured on EC2
SECRET_ARN=$(cat /etc/bitbank/db-secret-arn)

# Retrieve database credentials without printing the secret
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
        secret["host"], secret["port"]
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

