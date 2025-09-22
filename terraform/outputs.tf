output "ssh_command" {
  description = "SSH command to access the control plane node"
  value       = "ssh -i .ssh/${var.ssh_key_name}.pem ubuntu@${aws_instance.devops_ec2.public_ip}"
}