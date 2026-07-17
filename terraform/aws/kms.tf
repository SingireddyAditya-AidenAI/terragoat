resource "aws_kms_key" "main" {
  description = "KMS key for encrypting project resources (RDS, EBS)."

  # Do not specify a wide-open custom policy here; allow account default key policy
  deletion_window_in_days = 30

  tags = {
    Name = "${local.resource_prefix.value}-kms"
  }
}

resource "aws_kms_alias" "main_alias" {
  name          = "alias/${local.resource_prefix.value}-kms"
  target_key_id = aws_kms_key.main.key_id
}
