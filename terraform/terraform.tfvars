region           = "ap-south-1"
project          = "quevarx"
environment      = "prod"
vpc_cidr         = "10.0.0.0/16"
azs              = ["ap-south-1a", "ap-south-1b"]
alb_ingress_cidr = "0.0.0.0/0" # TODO: tighten to "<your-public-ip>/32" before apply
app_username     = "quevarx_airflow_svc"
master_username  = "quevarx_db_admin"