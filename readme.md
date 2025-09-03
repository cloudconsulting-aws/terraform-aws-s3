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

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >=1.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 3.0.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | 6.11.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [aws_s3_bucket.main](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket) | resource |
| [aws_s3_bucket_lifecycle_configuration.main](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_lifecycle_configuration) | resource |
| [aws_s3_bucket_versioning.main](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_versioning) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_bucket_name"></a> [bucket\_name](#input\_bucket\_name) | The name of the S3 bucket. | `string` | n/a | yes |
| <a name="input_enable_lifecycle_configuration"></a> [enable\_lifecycle\_configuration](#input\_enable\_lifecycle\_configuration) | Enable lifecycle configuration for the S3 bucket. | `bool` | `false` | no |
| <a name="input_enable_versioning"></a> [enable\_versioning](#input\_enable\_versioning) | Enable versioning for the S3 bucket. | `bool` | `false` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | A map of tags to assign to the bucket. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_bucket_arn"></a> [bucket\_arn](#output\_bucket\_arn) | The ARN of the S3 bucket |
| <a name="output_bucket_domain_name"></a> [bucket\_domain\_name](#output\_bucket\_domain\_name) | The bucket domain name |
| <a name="output_bucket_id"></a> [bucket\_id](#output\_bucket\_id) | The name of the S3 bucket |
| <a name="output_bucket_lifecycle_configuration_id"></a> [bucket\_lifecycle\_configuration\_id](#output\_bucket\_lifecycle\_configuration\_id) | The ID of the bucket lifecycle configuration |
| <a name="output_bucket_region"></a> [bucket\_region](#output\_bucket\_region) | The AWS region this bucket resides in |
| <a name="output_bucket_regional_domain_name"></a> [bucket\_regional\_domain\_name](#output\_bucket\_regional\_domain\_name) | The bucket regional domain name |
| <a name="output_bucket_versioning_enabled"></a> [bucket\_versioning\_enabled](#output\_bucket\_versioning\_enabled) | Whether versioning is enabled for the bucket |
<!-- END_TF_DOCS -->
