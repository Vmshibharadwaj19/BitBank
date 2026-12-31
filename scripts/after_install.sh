# Read the Secrets Manager ARN configured on EC2
SECRET_ARN=$(cat /etc/bitbank/db-secret-arn)

DB_HOST="bitbank-sql.c7ucieik4gm7.ap-southeast-2.rds.amazonaws.com"
DB_PORT="3306"

mkdir -p /etc/bitbank

# Retrieve database credentials without printing the secret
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