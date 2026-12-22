terraform {
  backend "s3" {
    bucket       = "terraform-state-project03-689217346693"
    key          = "project03/dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
