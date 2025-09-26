terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.14.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5.3"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.1.0"
    }
  }
}

resource "local_file" "ansible_inventory" {
  content = templatefile("${path.module}/inventory.tpl", {
    devops_ec2_ip = aws_instance.devops_ec2.public_ip
    ssh_key_path  = "../terraform/.ssh/${aws_key_pair.generated_key.key_name}.pem"
  })
  filename = "../ansible/hosts.ini"
}