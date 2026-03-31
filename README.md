# Lab DevOps - Ansible + Vagrant + Rocky Linux 9

Ambiente de laboratorio para pratica de Ansible com 3 VMs provisionadas via Vagrant no VMware Desktop.

## Arquitetura

```
+-------------------------------------------------+
|         Rede Privada: 192.168.1.0/24            |
|                                                  |
|  +------------------+                           |
|  |  control-node    |  192.168.1.2              |
|  |  Ansible         |----------+                |
|  +------------------+          |                |
|                                v                |
|  +------------------+   +------------------+   |
|  |     app01        |   |      db01        |   |
|  |  192.168.1.3     |   |  192.168.1.4     |   |
|  |  HTTP :80        |   |  MySQL :3306     |   |
|  +------------------+   +------------------+   |
+-------------------------------------------------+
```

## Pre-requisitos

- Vagrant >= 2.3
- VMware Desktop (Workstation ou Fusion)
- Vagrant VMware Plugin
- ~6 GB de RAM disponivel
- ~20 GB de espaco em disco

## Como usar

> IMPORTANTE: As VMs devem ser iniciadas NESSA ORDEM.

### 1. Subir o control-node

```powershell
cd control-node
vagrant up
```

### 2. Subir o app01

```powershell
cd ..\app01
vagrant up
```

### 3. Subir o db01

```powershell
cd ..\db01
vagrant up
```

### 4. Testar conectividade Ansible

```powershell
cd ..\control-node
vagrant ssh

# Dentro do control-node:
ansible -m ping all
```

Resultado esperado:
```
app01 | SUCCESS => { "ping": "pong" }
db01  | SUCCESS => { "ping": "pong" }
```

## VMs do laboratorio

| VM           | IP          | RAM  | Funcao             | Porta Host |
|--------------|-------------|------|--------------------|------------|
| control-node | 192.168.1.2 | 1 GB | Ansible Controller | -          |
| app01        | 192.168.1.3 | 1 GB | Servidor de App    | 8080->80   |
| db01         | 192.168.1.4 | 1 GB | Servidor de Banco  | -          |

## Estrutura do projeto

```
lab-devops-aula4/
├── README.md
├── .gitignore
├── control-node/
│   ├── Vagrantfile
│   └── provision.sh
├── app01/
│   ├── Vagrantfile
│   └── provision.sh
└── db01/
    ├── Vagrantfile
    └── provision.sh
```

## Sobre as chaves SSH

O control-node gera automaticamente um par de chaves RSA 4096 durante o provision.
A chave publica ja esta pre-configurada nos authorized_keys do app01 e db01.

> Se recriar o ambiente do zero, gere um novo par no control-node e atualize
> o authorized_keys nos provision.sh do app01 e db01.

## Licenca

MIT
