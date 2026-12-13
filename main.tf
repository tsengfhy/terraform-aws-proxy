/**
 * # Terraform AWS Proxy
 *
 * ## Introduction
 * This project automatically provisions an AWS instance that comes preconfigured with Shadowsocks as a proxy application.
 *
 * ## Usage
 * ### Prerequisites
 * 1.Install [Terraform](https://www.terraform.io/).\
 * 2.Configure a [credential file](https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-files.html) for the AWS CLI.
 *
 * ### Start Up
 * ```bash
 * terraform apply --auto-approve
 * ```
 *
 * ### Shut Down
 * ```bash
 * terraform destroy --auto-approve
 * ```
 */
resource "aws_key_pair" "this" {
  count = var.use_ssh ? 1 : 0

  key_name   = "${local.workspace}-key-${var.name}"
  public_key = file("${path.module}/certs/default.pub")
}

resource "aws_spot_instance_request" "this" {
  ami                         = data.aws_ssm_parameter.ami.value
  instance_type               = var.instance_type
  iam_instance_profile        = var.instance_profile_name != null ? split("/", data.aws_iam_instance_profile.selected[0].arn)[1] : null
  subnet_id                   = local.subnet_id
  vpc_security_group_ids      = [aws_security_group.this.id]
  associate_public_ip_address = true
  key_name                    = var.use_ssh ? aws_key_pair.this[0].key_name : null
  spot_type                   = "one-time"
  wait_for_fulfillment        = true

  user_data = templatefile("${path.module}/resources/bootstrap.sh.tpl", {
    port     = var.port,
    cipher   = var.cipher,
    password = var.password,
  })
}