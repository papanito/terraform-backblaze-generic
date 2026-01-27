## terraform-backblaze-generic

Terraform module to simplify [backblaze](https://www.backblaze.com/) setup of groups and projects.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_b2"></a> [b2](#requirement\_b2) | ~> 0.8 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_b2"></a> [b2](#provider\_b2) | 0.12.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [b2_bucket.buckets](https://registry.terraform.io/providers/Backblaze/b2/latest/docs/resources/bucket) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_b2_application_key"></a> [b2\_application\_key](#input\_b2\_application\_key) | Backblaze Application Key | `string` | n/a | yes |
| <a name="input_b2_key_id"></a> [b2\_key\_id](#input\_b2\_key\_id) | Backblaze Application Key ID | `string` | n/a | yes |
| <a name="input_buckets"></a> [buckets](#input\_buckets) | A list of configuration objects for Backblaze B2 buckets.<br/><br/>Each object in the list supports:<br/><br/>Required:<br/>- bucket\_name: The name of the bucket. Modifying this forces a new resource.<br/>- bucket\_type: The bucket type. Either 'allPublic' or 'allPrivate'.<br/><br/>Optional:<br/>- bucket\_info: Map of user-defined information to be stored with the bucket.<br/>- cors\_rules: A list of CORS configuration blocks:<br/>    - cors\_rule\_name: A human-readable name for the rule.<br/>    - allowed\_origins: List of origins the rule covers.<br/>    - allowed\_operations: List of operations (e.g., s3\_get, s3\_put).<br/>    - max\_age\_seconds: Max seconds a browser may cache the response.<br/>    - allowed\_headers: (Optional) List of allowed headers in pre-flight.<br/>    - expose\_headers: (Optional) List of headers exposed to the client.<br/>- default\_server\_side\_encryption: Encryption settings:<br/>    - algorithm: Algorithm used. 'AES256' is the only supported value.<br/>    - mode: Encryption mode.<br/>- file\_lock\_configuration: Object for object lock settings:<br/>    - is\_file\_lock\_enabled: Boolean flag (Default: false). Forces new resource.<br/>    - default\_retention: Retention settings:<br/>        - mode: 'compliance', 'governance', or 'none'.<br/>        - period: Object containing duration and unit ('days'\|'years').<br/>- lifecycle\_rules: A list of lifecycle configuration blocks:<br/>    - file\_name\_prefix: Files the rule applies to.<br/>    - days\_from\_hiding\_to\_deleting: Days to keep non-current versions.<br/>    - days\_from\_starting\_to\_canceling\_unfinished\_large\_files: Cleanup for failed uploads.<br/>    - days\_from\_uploading\_to\_hiding: Days until a file is automatically hidden. | <pre>list(object({<br/>    bucket_name = string<br/>    bucket_type = string<br/>    bucket_info = optional(map(string))<br/><br/>    cors_rules = optional(list(object({<br/>      cors_rule_name     = string<br/>      allowed_origins    = list(string)<br/>      allowed_operations = list(string)<br/>      max_age_seconds    = number<br/>      allowed_headers    = optional(list(string))<br/>      expose_headers     = optional(list(string))<br/>    })))<br/><br/>    default_server_side_encryption = optional(object({<br/>      algorithm = optional(string)<br/>      mode      = optional(string)<br/>    }))<br/><br/>    file_lock_configuration = optional(object({<br/>      is_file_lock_enabled = optional(bool)<br/>      default_retention = optional(object({<br/>        mode = string<br/>        period = optional(object({<br/>          duration = number<br/>          unit     = string<br/>        }))<br/>      }))<br/>    }))<br/><br/>    lifecycle_rules = optional(list(object({<br/>      file_name_prefix                                       = string<br/>      days_from_hiding_to_deleting                           = optional(number)<br/>      days_from_starting_to_canceling_unfinished_large_files = optional(number)<br/>      days_from_uploading_to_hiding                          = optional(number)<br/>    })))<br/>  }))</pre> | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_account_ids"></a> [account\_ids](#output\_account\_ids) | The account IDs that the bucket belongs to. |
| <a name="output_bucket_ids"></a> [bucket\_ids](#output\_bucket\_ids) | A map of bucket names to their unique IDs. |
| <a name="output_bucket_revisions"></a> [bucket\_revisions](#output\_bucket\_revisions) | A map of bucket names to their revision numbers. |
<!-- END_TF_DOCS -->
