# Terraform AWS EC2 Module

Módulo Terraform reutilizable para la creación de instancias EC2 en AWS.

---

# Objetivo

Este módulo permite desplegar recursos de cómputo en AWS utilizando Terraform y buenas prácticas de infraestructura modular.

---

# Recursos Implementados

- EC2 Instance
- Security Group
- Reglas SSH
- Reglas HTTP

---

# Variables

| Variable | Descripción |
|---|---|
| ami_id | AMI ID de la instancia |
| instance_type | Tipo de instancia EC2 |
| subnet_id | ID de la subnet |
| vpc_id | ID de la VPC |
| environment | Nombre del entorno |
| key_name | Nombre del Key Pair |

---

# Outputs

| Output | Descripción |
|---|---|
| instance_id | ID de la instancia |
| public_ip | IP pública |
| private_ip | IP privada |
| security_group_id | ID del Security Group |

---

# Uso del módulo

```hcl
module "compute" {
  source = "git::https://github.com/angelica25-ia/terraform-aws-ec2-AUY1105-AP.git"

  ami_id       = "ami-0c02fb55956c7d316"
  instance_type = "t2.micro"

  subnet_id = "subnet-123456"
  vpc_id    = "vpc-123456"

  key_name   = "my-key"
  environment = "dev"
}

Requisitos
Terraform >= 1.0
AWS Provider >= 5.0

Autor
Angelica Poblete