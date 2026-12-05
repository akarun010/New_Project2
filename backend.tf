terraform {
  backend "s3" {
    bucket         = "jenkins-s3practice"
    encrypt        = true
    key            = "jenkins-project/terraform.tfstate"
    dynamodb_table = "jenkins_lock"
    region         = "ap-southeast-2"
  }
}
