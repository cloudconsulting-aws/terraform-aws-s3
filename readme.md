# terraform-aws-s3

A Terraform module to provision an AWS S3 bucket with optional versioning and lifecycle configuration.  
Developed by **cloudnx**.

## Features

- Create an S3 bucket with custom tags
- Optional bucket versioning
- Optional lifecycle rules for storage transitions

## Usage

```terraform
module "s3_bucket" {
    source  = "cloudnx/terraform-aws-s3"
    bucket_name                   = "my-bucket"
    tags                          = { Environment = "dev" }
    enable_versioning             = true
    enable_lifecycle_configuration = true
}
```

## Variables

| Name                         | Type         | Default   | Description                                      |
|------------------------------|--------------|-----------|--------------------------------------------------|
| `bucket_name`                | `string`     | —         | The name of the S3 bucket.                       |
| `tags`                       | `map(string)`| `{}`      | A map of tags to assign to the bucket.           |
| `enable_versioning`          | `bool`       | `false`   | Enable versioning for the S3 bucket.             |
| `enable_lifecycle_configuration` | `bool`   | `false`   | Enable lifecycle configuration for the S3 bucket.|

## Outputs

| Name                          | Description                                   |
|-------------------------------|-----------------------------------------------|
| `bucket_id`                   | The name of the S3 bucket                     |
| `bucket_arn`                  | The ARN of the S3 bucket                      |
| `bucket_region`               | The AWS region this bucket resides in         |
| `bucket_domain_name`          | The bucket domain name                        |
| `bucket_regional_domain_name` | The bucket regional domain name               |
| `bucket_versioning_enabled`   | Whether versioning is enabled for the bucket  |
| `bucket_lifecycle_configuration_id` | The ID of the bucket lifecycle configuration |

## Requirements

- Terraform >= 1.0
- AWS provider >= 4.0

## Notes

- Ensure you have appropriate IAM permissions to manage S3 buckets.
- Lifecycle configuration transitions objects to lower-cost storage classes after 30 and 180 days.
- Versioning and lifecycle configuration are optional and controlled via variables.

## License

MIT License

## Authors

cloudnx
