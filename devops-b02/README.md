# Terraform Local no Linux

Este projeto tem como objetivo dar deploy de infraestrutura modular e reutilizável no ambiente AWS utilizando Terraform.

## Tecnologias Usadas

- [Terraform](https://developer.hashicorp.com/terraform)
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/?view=azure-cli-latest)
- [Azure Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)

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
- [Portal Azure](https://portal.azure.com/#home)


## Referencias

Os conteudos utilizados para leitura e aprendizado dos topicos utilizados neste projeto sao:
- [Terraform Documentation](https://developer.hashicorp.com/terraform/language)
- [Terraform Module Best Practices](https://developer.hashicorp.com/terraform/language/modules/develop/composition)
- [Terraform Sensitive Data](https://developer.hashicorp.com/terraform/language/manage-sensitive-data)
- [Cloud-Init Documentation](https://docs.cloud-init.io/en/latest/reference/modules.html)
- [Azure Documentation](https://learn.microsoft.com/en-us/azure/)
- [Azure Provider Documentation](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)