pipeline {
    agent any
    tools {
        terraform 'terraform'
    }
    withCredentials([[
                    $class: "AmazonWebServicesCredentialsBinding",
                    credentialsId: "Task-Api-AWS",
                    accessKeyVariable: "AWS_ACCESS_KEY_ID",
                    secretKeyVariable: "AWS_SECRET_ACCESS_KEY"
                ]]) {
        stages {
        stage("Bulid") {
            steps{  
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
}
