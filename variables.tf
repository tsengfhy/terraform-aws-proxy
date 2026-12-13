variable "name" {
  description = "Name of the application. Defaults to `proxy` if omitted."
  type        = string
  default     = "proxy"
}

variable "default_tags" {
  description = "Default tags to apply to the application's resources."
  type        = map(string)
  default     = {}
}

variable "port" {
  description = "Port on which the application listens. Defaults to `8080` if omitted."
  type        = number
  default     = 8080
}

variable "cipher" {
  description = "Encryption cipher used by the application. Defaults to `2022-blake3-aes-128-gcm` if omitted."
  type        = string
  default     = "2022-blake3-aes-128-gcm"
}

variable "password" {
  description = "Password used by the application."
  type        = string
}

variable "region" {
  description = "The region in which to provision the application. Defaults to `ap-northeast-1` (Tokyo) if omitted."
  type        = string
  default     = "ap-northeast-1"
}

variable "vpc_id" {
  description = "The VPC in which to provision the application. Defaults to the default VPC if omitted."
  type        = string
  default     = null
}

variable "ami_parameter_name" {
  description = "Name of the SSM parameter that specifies the instance AMI. Defaults to the latest Amazon Linux kernel AMI if omitted."
  type        = string
  default     = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

variable "instance_type" {
  description = "Instance type to use for the instance. Defaults to `t3.micro` if omitted."
  type        = string
  default     = "t3.micro"
}

variable "instance_profile_name" {
  description = "IAM Instance Profile to launch the instance with."
  type        = string
  default     = null
}

variable "use_ssh" {
  description = "Whether to enable SSH."
  type        = bool
  default     = false
}

variable "use_dns" {
  description = "Whether to create a DNS hostname for the application."
  type        = bool
  default     = false
}

variable "domain" {
  description = "Domain name used to create the DNS hostname. Required only when `use_dns` is `true`."
  type        = string
  default     = null
}
