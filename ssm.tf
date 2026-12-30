resource "aws_ssm_parameter" "image" {
  #checkov:skip=CKV2_AWS_34:Value is a non-secret image reference, so SecureString is not needed.
  name  = "${local.ssm_prefix}/image"
  type  = "String"
  value = "${module.ecr.repository_url}:${local.deploy_tag}"

  tags = module.this.tags
}