# Unit tests for terraform-aws-lambda-runtime.
# These run with `command = plan` against a mocked AWS provider: no real
# resources are created and no AWS credentials are needed.

mock_provider "aws" {}

variables {
  namespace = "test"
  name      = "app"
}

run "defaults" {
  command = plan

  assert {
    condition     = local.deploy_tag == "latest"
    error_message = "deploy_tag should default to latest."
  }

  assert {
    condition     = aws_ssm_parameter.image.type == "String"
    error_message = "The image reference should be stored as a plain String parameter."
  }
}

run "ssm_prefix_from_label" {
  command = plan

  variables {
    attributes = ["golang"]
  }

  assert {
    condition     = local.ssm_prefix == "/test/app/golang"
    error_message = "The SSM prefix should be /<namespace>/<name>/<attributes>."
  }

  assert {
    condition     = aws_ssm_parameter.image.name == "/test/app/golang/image"
    error_message = "The image parameter should live under the SSM prefix."
  }
}

run "custom_deploy_tag" {
  command = plan

  variables {
    deploy_tag = "v1.2.3"
  }

  assert {
    condition     = local.deploy_tag == "v1.2.3"
    error_message = "deploy_tag should be passed through."
  }
}
