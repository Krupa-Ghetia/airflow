#!/bin/sh
set -eu

# KV v2 mount at airflow/
if ! vault secrets list | grep -q '^airflow/'; then
    echo "[bootstrap] enabling KV V2 at airflow/"
    vault secrets enable -path=airflow kv-v2
else
    echo "[bootstrap] KV V2 at airflow already present"
fi

echo "[bootstrap] writing policies"
vault policy write airflow-secrets /policies/airflow-secrets.hcl
vault policy write quantrisk-secrets /policies/quantrisk-secrets.hcl

echo "[bootstrap] done."