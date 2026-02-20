terraform {
  backend "s3" {
    bucket         = "todo-application-15399"   # Replace with your S3 bucket name
    key            = "terraform.tfstate"  # Path inside the bucket
    region         = "ap-south-1"                  # AWS region of the bucket
    encrypt        = true                          # Enables encryption of state at rest
    use_lockfile   = true
    profile = "dev-terraform"
  }
}
