#!/usr/bin/env bash

echo "Configurando chaves..."
tee -a /home/vagrant/.ssh/authorized_keys > /dev/null <<EOT
ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQC4iMWn3gfWV6NnzPZexc3MxAhmn9RVc4VjN+kPILFu0KrY0HVyXPkE7AWqaWOf3zEZXka0T6urNb/VC2tF+3KmFTKKIhrDIAVgouNdA5mGC52uAUwDWQs9TfOkCWkCJaHOp+cYvdO3KBlYlYlwXR54hFRb3LVMzIHEjued1VUpKTNtvnhij0jxAHikIvU+Cs6q3jD8DQzKBLEJr+3TysuhXbwLxJUR5WdMLPtobCicMR2ToPOnrsNUhkuSwOaMysTa/Q3jdRdr7WDe1U3z8HlCaVvwzIBAZGnEjk3qFYEGXMlP52uuN8kJDpt9/5ZUnQnZvJPwLFFZaELk5Wk4CxjwExTFhBYGJL8EoXDvX9ljPaUmkBGvXCJiCis9+EaXwlnSNpFhC8JQePW9kNAuNby2zk/in/iailTTysIWw3/5Q/rAaE0C0ZAwhSZZdI+AqGTbLIiqCWN6R23dXrkeUAQ87zqlkHCnDmkZO4vRB/KLO5T4rIcGT5bNBCiEG96TW7BTIJ8wQOQt9ZfM7eCFgOawsjZl79izPrbhmC3MG+ziJHeUclaNwHWastwKNV5LPiYot/n7fTVcuhQofwBVV+7FZstTXkRQdrQDxFpLqk5EQK3GQQVVA5ML2OAv7tNA5CaFcUSvAdUQjuz5uOO7Pt/YMBHdyw61KYrqImkKjb7Ucw== vagrant@control-node
EOT

echo "Configurando /etc/hosts..."
tee -a /etc/hosts > /dev/null <<EOT
192.168.1.2 control-node
192.168.1.3 app01
192.168.1.4 db01
EOT

echo "Configurando firewall..."
systemctl enable firewalld
systemctl start firewalld
firewall-cmd --permanent --add-service=http
firewall-cmd --reload

echo "=== app01 pronto! ==="
