pipeline {
    agent any
    environment {
    AWS_ACCESS_KEY_ID     = credentials('aws_access_key')
    AWS_SECRET_ACCESS_KEY = credentials('aws_secret_key')
    AWS_DEFAULT_REGION    = 'ap-southeast-2'

    TF_VAR_token          = credentials('VAULT_TOKEN')
    // Non-secret variables (omit these 5 if you put them in terraform.tfvars instead)
    TF_VAR_vpc_cidr       = '10.0.0.0/16'
    TF_VAR_subnet_cidr    = '10.0.1.0/24'
    TF_VAR_vpc_id         = 'vpc-0361a2a1ae3a12fc1'
    TF_VAR_ami            = 'ami-053ba1bd74519b67b'
    TF_VAR_type           = 't3.micro'
}
    tools {
        terraform 'terraform'
    }
    stages {
        stage("Bulid") {
            steps{  
                sh "terraform fmt -check"
                sh 'TF_LOG=DEBUG terraform init -input=false'
                sh "terraform init"
                echo "Terraform Initialized"
            }
        }
        stage("Test") {
            steps{
                sh "terraform plan"
                echo "Terraform Tested"
            }
        }
        stage("Deploy") {
            steps{
                sh "terraform apply"
                echo "Terraform Deployed"
            }
        }
    }
}
