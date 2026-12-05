pipeline {
    agent any
    environment {
    AWS_ACCESS_KEY_ID     = credentials('aws_access_key')
    AWS_SECRET_ACCESS_KEY = credentials('aws_secret_key')
    AWS_DEFAULT_REGION    = 'ap-southeast-2'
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
