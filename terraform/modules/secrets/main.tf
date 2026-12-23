resource "aws_secretsmanager_secret" "this" {
  for_each = var.secret_names

  name                    = "${var.project}/${each.key}"
  description             = "Quevarx ${each.key} - value set out of band."
  recovery_window_in_days = 0

  tags = {
    Name = "${var.project}-${each.key}"
  }
}

resource "aws_secretsmanager_secret_version" "placeholder" {
  for_each = aws_secretsmanager_secret.this

  secret_id     = each.value.id
  secret_string = "PLACEHOLDER_SET_OUT_OF_BAND"

  lifecycle {
    ignore_changes = [secret_string]
  }
}

data "aws_iam_policy_document" "assume_role" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "ec2_secrets" {
  name               = "${var.project}-ec2-secrets-role"
  description        = "Identity for the Airflow EC2 box; read-only on ${var.project}/* secrets."
  assume_role_policy = data.aws_iam_policy_document.assume_role.json

  tags = {
    Name = "${var.project}-ec2-secrets-role"
  }
}

data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

data "aws_iam_policy_document" "secrets_read" {
  statement {
    sid     = "ReadQuevarXSecrets"
    actions = ["secretsmanager.GetSecretValue"]
    resources = [
      "arn:aws:secretsmanager:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:secret:${var.project}/*"
    ]
  }
}

resource "aws_iam_policy" "secrets_read" {
  name        = "${var.project}-secrets-read"
  description = "Least-privilege read on Secrets Manager entries under the ${var.project}/ prefix."
  policy      = data.aws_iam_policy_document.secrets_read.json

  tags = {
    Name = "${var.project}-secrets-read"
  }
}

resource "aws_iam_policy_attachement" "secrets_read" {
  role       = aws_iam_role.ec2_secrets.name
  policy_arn = aws_iam_policy.secrets_read.arn
}