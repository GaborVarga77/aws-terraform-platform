terraform {
  backend "s3" {
    bucket       = "gaborvarga77-tf-platform-state"
    key          = "bootstrap/terraform.tfstate"
    region       = "eu-west-1"
    use_lockfile = true
  }
}
