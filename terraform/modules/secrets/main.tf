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