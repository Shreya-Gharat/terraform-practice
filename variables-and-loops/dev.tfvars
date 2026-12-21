environment          = "dev"
scratch_bucket_count = 2

buckets = {
  logs = {
    purpose   = "application logs"
    keep_days = 30
  }
  uploads = {
    purpose   = "user uploads"
    keep_days = 90
  }
  backups = {
    purpose   = "database backups"
    keep_days = 365
  }
}