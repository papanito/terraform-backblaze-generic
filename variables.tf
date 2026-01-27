variable "b2_key_id" {
  description = "Backblaze Application Key ID"
  type        = string
  sensitive   = true
}

variable "b2_application_key" {
  description = "Backblaze Application Key"
  type        = string
  sensitive   = true
}

variable "buckets" {
  description = <<EOT
A list of configuration objects for Backblaze B2 buckets.

Each object in the list supports:

Required:
- bucket_name: The name of the bucket. Modifying this forces a new resource.
- bucket_type: The bucket type. Either 'allPublic' or 'allPrivate'.

Optional:
- bucket_info: Map of user-defined information to be stored with the bucket.
- cors_rules: A list of CORS configuration blocks:
    - cors_rule_name: A human-readable name for the rule.
    - allowed_origins: List of origins the rule covers.
    - allowed_operations: List of operations (e.g., s3_get, s3_put).
    - max_age_seconds: Max seconds a browser may cache the response.
    - allowed_headers: (Optional) List of allowed headers in pre-flight.
    - expose_headers: (Optional) List of headers exposed to the client.
- default_server_side_encryption: Encryption settings:
    - algorithm: Algorithm used. 'AES256' is the only supported value.
    - mode: Encryption mode.
- file_lock_configuration: Object for object lock settings:
    - is_file_lock_enabled: Boolean flag (Default: false). Forces new resource.
    - default_retention: Retention settings:
        - mode: 'compliance', 'governance', or 'none'.
        - period: Object containing duration and unit ('days'|'years').
- lifecycle_rules: A list of lifecycle configuration blocks:
    - file_name_prefix: Files the rule applies to.
    - days_from_hiding_to_deleting: Days to keep non-current versions.
    - days_from_starting_to_canceling_unfinished_large_files: Cleanup for failed uploads.
    - days_from_uploading_to_hiding: Days until a file is automatically hidden.
EOT
  type = list(object({
    bucket_name = string
    bucket_type = string
    bucket_info = optional(map(string))

    cors_rules = optional(list(object({
      cors_rule_name     = string
      allowed_origins    = list(string)
      allowed_operations = list(string)
      max_age_seconds    = number
      allowed_headers    = optional(list(string))
      expose_headers     = optional(list(string))
    })))

    default_server_side_encryption = optional(object({
      algorithm = optional(string)
      mode      = optional(string)
    }))

    file_lock_configuration = optional(object({
      is_file_lock_enabled = optional(bool)
      default_retention = optional(object({
        mode = string
        period = optional(object({
          duration = number
          unit     = string
        }))
      }))
    }))

    lifecycle_rules = optional(list(object({
      file_name_prefix                                       = string
      days_from_hiding_to_deleting                           = optional(number)
      days_from_starting_to_canceling_unfinished_large_files = optional(number)
      days_from_uploading_to_hiding                          = optional(number)
    })))
  }))
}
