# Define the local provider
terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

# Create a local file resource
resource "local_file" "hello_file" {
  content  = "Hello, Terraform!"
  filename = "${path.module}/hello.txt"
}

# Output the path to the created file
output "file_path" {
  value = local_file.hello_file.filename
}
