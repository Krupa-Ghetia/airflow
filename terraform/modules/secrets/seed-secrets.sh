set -euo pipefail

PROJECT="quevarx"
REGION="ap-south-1"
ENV_FILE="$(cd "$(dirname "$0")/../../.." && pwd)/.env"

put() {
  aws secretsmanager put-secret-value \
    --region "$REGION" \
    --secret-id "${PROJECT}/$1" \
    --secret-string "$2" >/dev/null
  echo "  ✔ ${PROJECT}/$1"
}

source "$ENV_FILE"
echo "Seeding existing keys from ${ENV_FILE} ..."
put fernet-key     "$FERNET_KEY"
put jwt-secret     "$AIRFLOW__API_AUTH__JWT_SECRET"
put session-secret "$AIRFLOW__API__SECRET_KEY"


TFVARS="$(cd "$(dirname "$0")/../.." && pwd)/local.auto.tfvars"
MASTER_PW="$(grep -E '^\s*master_password\s*=' "$TFVARS" | sed -E 's/.*=\s*"(.*)"\s*$/\1/')"
echo "Seeding master-db-password from ${TFVARS} ..."
put master-db-password "$MASTER_PW"


APP_PW="$(aws secretsmanager get-secret-value --region "$REGION" \
          --secret-id "${PROJECT}/app-db-password" \
          --query SecretString --output text 2>/dev/null || true)"
if [[ -z "$APP_PW" || "$APP_PW" == "PLACEHOLDER_SET_OUT_OF_BAND" ]]; then
  APP_PW="$(openssl rand -base64 24 | tr -d '/+=@')"   # RDS-safe charset
  echo "Generated a new app-db-password."
fi
put app-db-password "$APP_PW"

echo "Done. All five quevarx/ secrets seeded."