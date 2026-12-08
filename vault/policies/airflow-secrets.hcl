path "airflow/data/connections/*"       { capabilities = ["read"]}
path "airflow/data/variables/*"         { capabilities = ["read"]}
path "airflow/metadata/connections/*"   { capabilities = ["read", "list"]}
path "airflow/metadata/variables/*"     { capabilities = ["read", "list"]}