provider "vault" {
  address = "http://127.0.0.1:8200"
  token   = credentials("VAULT_TOKEN")
}

data "vault_generic_secret" "aws_credentials" {
  path = "secret/aws/credentials"
}

provider "aws" {
  region     = "ap-southeast-2"
  access_key = data.vault_generic_secret.aws_credentials.data["access_key"]
  secret_key = data.vault_generic_secret.aws_credentials.data["secret_key"]
}
