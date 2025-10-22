# DO NOT COMMIT SECRETS. keep empty and inject via CI:
# terraform init -backend-config=backend.hcl -backend-config="conn_str=${TF_BACKEND_CONN_STR}"
conn_str   = ""
schema_name = "tfstate_staging_network"
