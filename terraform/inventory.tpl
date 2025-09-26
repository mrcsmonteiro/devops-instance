[all]
devops_ec2 ansible_host=${devops_ec2_ip} ansible_user=ubuntu ansible_ssh_private_key_file=${ssh_key_path}

[all:vars]
ansible_python_interpreter=/usr/bin/python3
