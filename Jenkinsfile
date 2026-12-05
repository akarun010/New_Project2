pipeline {
    agent any
    tools {
        terraform 'terraform'
    }
    stages {
        stage("Bulid") {
            steps{  
                sh "terraform fmt -check"
                withCredentials([[
                    $class: "AmazonWebServicesCredentialsBinding",
                    credentialsId: "AWS",
                    accessKeyVariable: "AWS_ACCESS_KEY_ID",
                    secretKeyVariable: "AWS_SECRET_ACCESS_KEY"
                ]]) {
                      sh "terraform init"
                }
                echo "Terraform Initialized"
            }
        }
        stage("Test") {
            steps{
                 withCredentials([[
                    $class: "AmazonWebServicesCredentialsBinding",
                    credentialsId: "AWS",
                    accessKeyVariable: "AWS_ACCESS_KEY_ID",
                    secretKeyVariable: "AWS_SECRET_ACCESS_KEY"
                ]]) {
                      sh "terraform plan"
                }
                echo "Terraform Tested"
            }
        }
        stage("Deploy") {
            steps{
                 withCredentials([[
                    $class: "AmazonWebServicesCredentialsBinding",
                    credentialsId: "AWS",
                    accessKeyVariable: "AWS_ACCESS_KEY_ID",
                    secretKeyVariable: "AWS_SECRET_ACCESS_KEY"
                ]]) {
                     sh "terraform apply"
                }
                echo "Terraform Deployed"
            }
        }
    }
}
