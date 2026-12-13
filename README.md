<!-- BEGIN_TF_DOCS -->
# Terraform AWS Proxy

## Introduction
This project automatically provisions an AWS instance that comes preconfigured with Shadowsocks as a proxy application.

## Usage
### Prerequisites
1.Install [Terraform](https://www.terraform.io/).\
2.Configure a [credential file](https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-files.html) for the AWS CLI.

### Start Up
```bash
terraform apply --auto-approve
```

### Shut Down
```bash
terraform destroy --auto-approve
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_name"></a> [name](#input\_name) | Name of the application. Defaults to `proxy` if omitted. | `string` | `"proxy"` | no |
| <a name="input_default_tags"></a> [default\_tags](#input\_default\_tags) | Default tags to apply to the application's resources. | `map(string)` | `{}` | no |
| <a name="input_port"></a> [port](#input\_port) | Port on which the application listens. Defaults to `8080` if omitted. | `number` | `8080` | no |
| <a name="input_cipher"></a> [cipher](#input\_cipher) | Encryption cipher used by the application. Defaults to `2022-blake3-aes-128-gcm` if omitted. | `string` | `"2022-blake3-aes-128-gcm"` | no |
| <a name="input_password"></a> [password](#input\_password) | Password used by the application. | `string` | n/a | yes |
| <a name="input_region"></a> [region](#input\_region) | The region in which to provision the application. Defaults to `ap-northeast-1` (Tokyo) if omitted. | `string` | `"ap-northeast-1"` | no |
| <a name="input_vpc_id"></a> [vpc\_id](#input\_vpc\_id) | The VPC in which to provision the application. Defaults to the default VPC if omitted. | `string` | `null` | no |
| <a name="input_ami_parameter_name"></a> [ami\_parameter\_name](#input\_ami\_parameter\_name) | Name of the SSM parameter that specifies the instance AMI. Defaults to the latest Amazon Linux kernel AMI if omitted. | `string` | `"/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"` | no |
| <a name="input_instance_type"></a> [instance\_type](#input\_instance\_type) | Instance type to use for the instance. Defaults to `t3.micro` if omitted. | `string` | `"t3.micro"` | no |
| <a name="input_instance_profile_name"></a> [instance\_profile\_name](#input\_instance\_profile\_name) | IAM Instance Profile to launch the instance with. | `string` | `null` | no |
| <a name="input_use_ssh"></a> [use\_ssh](#input\_use\_ssh) | Whether to enable SSH. | `bool` | `false` | no |
| <a name="input_use_dns"></a> [use\_dns](#input\_use\_dns) | Whether to create a DNS hostname for the application. | `bool` | `false` | no |
| <a name="input_domain"></a> [domain](#input\_domain) | Domain name used to create the DNS hostname. Required only when `use_dns` is `true`. | `string` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_hostname"></a> [hostname](#output\_hostname) | DNS hostname created for the application, if DNS is enabled. |
| <a name="output_ip"></a> [ip](#output\_ip) | Public IP address of the application. |
| <a name="output_port"></a> [port](#output\_port) | Port on which the application listens. |
| <a name="output_cipher"></a> [cipher](#output\_cipher) | Encryption cipher used by the application. |
| <a name="output_password"></a> [password](#output\_password) | Password used by the application. |

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.2 |



## Resources

| Name | Type |
|------|------|
| [aws_default_subnet.default](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/default_subnet) | resource |
| [aws_default_vpc.default](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/default_vpc) | resource |
| [aws_key_pair.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/key_pair) | resource |
| [aws_route53_record.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route53_record) | resource |
| [aws_security_group.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group) | resource |
| [aws_security_group_rule.icmp](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group_rule) | resource |
| [aws_security_group_rule.outbound](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group_rule) | resource |
| [aws_security_group_rule.ssh](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group_rule) | resource |
| [aws_security_group_rule.tcp](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group_rule) | resource |
| [aws_security_group_rule.udp](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group_rule) | resource |
| [aws_spot_instance_request.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/spot_instance_request) | resource |
| [aws_availability_zones.available](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/availability_zones) | data source |
| [aws_iam_instance_profile.selected](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_instance_profile) | data source |
| [aws_region.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/region) | data source |
| [aws_route53_zone.selected](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/route53_zone) | data source |
| [aws_ssm_parameter.ami](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/ssm_parameter) | data source |
| [aws_subnets.selected](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/subnets) | data source |
| [aws_vpc.selected](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/vpc) | data source |


<!-- END_TF_DOCS -->