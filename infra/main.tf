# Este arquivo só é ANALISADO pelo Checkov. Não rode terraform apply.
provider "aws" {
  region = "ap-southeast-2"
}

# VULNERABILIDADE 8: bucket sem criptografia, versionamento ou bloqueio de acesso público
resource "aws_s3_bucket" "dados" {
  bucket = "devsecops-lab-dados-exemplo"
}

# VULNERABILIDADE 9: SSH aberto para a internet inteira
resource "aws_security_group" "web" {
  name        = "devsecops-lab-web"
  description = "SG do lab"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}