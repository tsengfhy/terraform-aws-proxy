output "hostname" {
  description = "DNS hostname created for the application, if DNS is enabled."
  value       = var.use_dns ? aws_route53_record.this[0].fqdn : ""
}

output "ip" {
  description = "Public IP address of the application."
  value       = aws_spot_instance_request.this.public_ip
}

output "port" {
  description = "Port on which the application listens."
  value       = var.port
}

output "cipher" {
  description = "Encryption cipher used by the application."
  value       = var.cipher
}

output "password" {
  description = "Password used by the application."
  value       = var.password
}