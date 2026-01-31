resource "b2_bucket" "buckets" {
  # Convert list to map using bucket_name as the unique key
  for_each = { for b in var.buckets : b.bucket_name => b }

  bucket_name = each.value.bucket_name
  bucket_type = each.value.bucket_type
  bucket_info = each.value.bucket_info

  # Logic to handle simplified encryption
  dynamic "default_server_side_encryption" {
    for_each = each.value.encryption_mode != null ? [1] : []
    content {
      algorithm = each.value.encryption_algorithm
      mode      = each.value.encryption_mode
    }
  }

  # Logic to map flat retention fields to nested provider blocks
  dynamic "file_lock_configuration" {
    for_each = each.value.lock_enabled ? [1] : []
    content {
      is_file_lock_enabled = true

      dynamic "default_retention" {
        for_each = each.value.retention_mode != null ? [1] : []
        content {
          mode = each.value.retention_mode

          dynamic "period" {
            for_each = each.value.retention_duration != null ? [1] : []
            content {
              duration = each.value.retention_duration
              unit     = each.value.retention_unit
            }
          }
        }
      }
    }
  }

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
