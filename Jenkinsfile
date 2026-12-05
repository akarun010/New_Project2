pipeline {
    agent any
    stages {
        stage("Bulid") {
            steps{
                sh 'sudo apt install -y terraform'   
                sh "terraform fmt -check"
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
