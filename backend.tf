terraform {
  backend "s3" {
    bucket       = "nahde-tfstate-2026-1130"
    key          = "nahde-codepipeline-lab/terraform.tfstate"
    region       = "eu-north-1"
    use_lockfile = true
  }
}
