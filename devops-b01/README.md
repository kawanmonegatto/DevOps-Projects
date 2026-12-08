# Terraform Local no Linux

Este projeto tem como objetivo dar deploy de infraestrutura modular e reutilizável no ambiente AWS utilizando Terraform. O ambiente e suas dependencias ficam isolados em uma conta ja em uso.

## Tecnologias Usadas

- [Terraform](https://developer.hashicorp.com/terraform)
- [AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)

## Estrutura do Projeto

| Modulos        | Descricao                            |
| -------------- |:------------------------------------:|
| ec2            | Criação das VMs                      |
| network        | Criação de NIC                       |
| security-group | Criação de volumes de armazenamento  |
| vpc            | Criação de VPC-GW-Subnet-Route Table |

```
devops-project/
├── environments/               # Configuração de ambientes
|   ├── ec2.auto.tfvar          # Configuração do Cloud-Init
|   ├── main.tf                 # Orquestracao dos modulos no ambiente
|   ├── providers.tf            # Carregar Informacoes de Providers 
|   ├── variables.tf            # Declaracao de variaveis
|   └── versions.tf             # Carregar versoes de Providers 
└── modules/                    # Modulo reutilizaveis
    ├── ec2/                    # Modulo de VMs
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    ├── network/                # Modulo de NIC (Opcional)
    │   ├── main.tf
    │   └── outputs.tf
    ├── security-group/         # Modulo de Firewall
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    └── vpc/                    # Modulo de rede
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

## Como usar

Links Uteis:
- [AWS Services Pannel](console.aws.amazon.com/console/services)

Requisitos
Primeiro crie um keypair no painel EC2 e coloque em um arquivo terraform.tfvars no formato .pem
    my-access-key = ""
    my-secret-key = ""

```
Variaveis de entrada
main.tf
    VPC
        vpc_cidr        = "10.0.0.0/16" # Bloco IPV4 da VPC
        subnet_cidr     = "10.0.1.0/24" # Bloco IPV4 da subnet
        av_zone         = "sa-east-1a" # Zone de hospedagem
        route_cidr_ipv4 = "0.0.0.0/0" # Rota de trafego IPV4
        route_cidr_ipv6 = "::/0" # Rota de trafego IPV6
        tag_name        = "ambiente" # Tag para identificacao de recursos, recomendavel nome do ambiente
    security-group
        name           = "allow-ssh-http-https" # Nome do grupo de seguranca
        group_descript = "Web Access" # Descricao do grupo de seguranca
        tag_name       = "ambiente" # Tag para identificacao de recursos, recomendavel nome do ambiente
ec2.auto.tfvars
    ami           = "ami-0f441bd6af0596ef7" # Imagem para instalacao na VM
    instance_type = "t3.micro" # Tipo da instancia
    av_zone       = "sa-east-1a" # Zona de hospedagem
    key_name      = "Terraform-Key" # Key Name
    tag_name      = "terraform-dev"
    private_ip    = "10.0.1.200" # IP Privado
```

## Referencias

Os conteudos utilizados para leitura e aprendizado dos topicos utilizados neste projeto sao:
- [Terraform Documentation](https://developer.hashicorp.com/terraform/language)
- [Terraform Module Best Practices](https://developer.hashicorp.com/terraform/language/modules/develop/composition)
- [Terraform Sensitive Data](https://developer.hashicorp.com/terraform/language/manage-sensitive-data)
- [Cloud-Init Documentation](https://docs.cloud-init.io/en/latest/reference/modules.html)
- [AWS Documentation](https://docs.aws.amazon.com/)
- [AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)