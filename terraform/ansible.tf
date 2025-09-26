resource "null_resource" "ansible_provisioning" {
  connection {
    type        = "ssh"
    user        = "ubuntu"
    host        = aws_instance.devops_ec2.public_ip
    private_key = file(".ssh/${var.ssh_key_name}.pem")
    timeout     = "5m"
  }

  triggers = {
    # Generate a hash of all Ansible playbook files in the directory
    # This ensures a change in ANY file will trigger a re-run
    ansible_content_hash = sha1(join("", [
      for f in fileset("../ansible", "**/*.yml") : file("../ansible/${f}")
    ]))
  }

  provisioner "remote-exec" {
    inline = ["true"]
  }

  provisioner "local-exec" {
    working_dir = "../ansible"
    command     = "ansible-playbook playbook.yml"
  }
}