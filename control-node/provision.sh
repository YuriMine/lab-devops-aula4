#!/usr/bin/env bash

echo "Instalando dependencias..."
dnf install -y epel-release

echo "Instalando Ansible..."
dnf install -y ansible

echo "Configurando /etc/hosts..."
tee -a /etc/hosts > /dev/null <<EOT
192.168.1.2 control-node
192.168.1.3 app01
192.168.1.4 db01
EOT

echo "Configurando Ansible global..."
cat >> /etc/ansible/ansible.cfg <<EOT

[defaults]
host_key_checking = False
remote_user = vagrant
private_key_file = ~/.ssh/id_rsa
EOT

echo "Gerando chave SSH para o usuario vagrant..."
sudo -u vagrant ssh-keygen -t rsa -b 4096 \
  -C "vagrant@control-node" \
  -f /home/vagrant/.ssh/id_rsa \
  -N ""

echo "Configurando inventario Ansible..."
cat > /etc/ansible/hosts <<EOT
[app]
app01 ansible_host=192.168.1.3

[db]
db01 ansible_host=192.168.1.4

[lab:children]
app
db

[lab:vars]
ansible_user=vagrant
ansible_private_key_file=/home/vagrant/.ssh/id_rsa
ansible_ssh_common_args='-o StrictHostKeyChecking=no'
EOT

echo ""
echo "=== control-node pronto! ==="
echo "Chave publica gerada:"
cat /home/vagrant/.ssh/id_rsa.pub
