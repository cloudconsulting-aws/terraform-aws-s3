module "s3" {
  source                         = "../"
  bucket_name                    = "my-unique-bucket-name-12345"
  enable_versioning              = true
  enable_lifecycle_configuration = true
  tags = {
    Environment = "Dev"
    Project     = "TerraformS3Example"
  }
}
