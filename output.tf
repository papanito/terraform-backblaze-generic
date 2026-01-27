output "account_ids" {
  description = "The account IDs that the bucket belongs to."
  value       = { for k, v in b2_bucket.buckets : k => v.account_id }
}

output "bucket_ids" {
  description = "A map of bucket names to their unique IDs."
  value       = { for k, v in b2_bucket.buckets : k => v.bucket_id }
}

output "bucket_revisions" {
  description = "A map of bucket names to their revision numbers."
  value       = { for k, v in b2_bucket.buckets : k => v.revision }
}
