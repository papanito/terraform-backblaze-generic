resource "b2_bucket" "buckets" {
  # Convert list to map using bucket_name as the unique key
  for_each = { for b in var.buckets : b.bucket_name => b }

  bucket_name = each.value.bucket_name
  bucket_type = each.value.bucket_type
  bucket_info = each.value.bucket_info

  dynamic "cors_rules" {
    for_each = each.value.cors_rules != null ? each.value.cors_rules : []
    content {
      cors_rule_name     = cors_rules.value.cors_rule_name
      allowed_origins    = cors_rules.value.allowed_origins
      allowed_operations = cors_rules.value.allowed_operations
      max_age_seconds    = cors_rules.value.max_age_seconds
      allowed_headers    = cors_rules.value.allowed_headers
      expose_headers     = cors_rules.value.expose_headers
    }
  }

  dynamic "default_server_side_encryption" {
    for_each = each.value.default_server_side_encryption != null ? [each.value.default_server_side_encryption] : []
    content {
      algorithm = default_server_side_encryption.value.algorithm
      mode      = default_server_side_encryption.value.mode
    }
  }

  dynamic "file_lock_configuration" {
    for_each = each.value.file_lock_configuration != null ? [each.value.file_lock_configuration] : []
    content {
      is_file_lock_enabled = file_lock_configuration.value.is_file_lock_enabled

      dynamic "default_retention" {
        for_each = file_lock_configuration.value.default_retention != null ? [file_lock_configuration.value.default_retention] : []
        content {
          mode = default_retention.value.mode

          dynamic "period" {
            for_each = default_retention.value.period != null ? [default_retention.value.period] : []
            content {
              duration = period.value.duration
              unit     = period.value.unit
            }
          }
        }
      }
    }
  }

  dynamic "lifecycle_rules" {
    for_each = each.value.lifecycle_rules != null ? each.value.lifecycle_rules : []
    content {
      file_name_prefix                                       = lifecycle_rules.value.file_name_prefix
      days_from_hiding_to_deleting                           = lifecycle_rules.value.days_from_hiding_to_deleting
      days_from_starting_to_canceling_unfinished_large_files = lifecycle_rules.value.days_from_starting_to_canceling_unfinished_large_files
      days_from_uploading_to_hiding                          = lifecycle_rules.value.days_from_uploading_to_hiding
    }
  }
}
