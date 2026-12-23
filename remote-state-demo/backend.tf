terraform {
  backend "s3" {
    bucket       = "tf-practice-state-e804b986"
    key          = "remote-state-demo/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
