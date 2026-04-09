resource "aws_s3_bucket" "s3_bucket" {
  bucket = "my-first-tf-bucket-10042026"

  tags = {
    Name        = "My S3 Bucket"
    Environment = "Dev"
  }
}

resource "aws_s3_bucket_ownership_controls" "s3_bucket_ownership_controls" {
  bucket = aws_s3_bucket.s3_bucket.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
  
}

resource "aws_s3_bucket_public_access_block" "s3_bucket_public_access_block" {
  bucket = aws_s3_bucket.s3_bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_acl" "example" {
    depends_on = [ 
        aws_s3_bucket_ownership_controls.s3_bucket_ownership_controls,
        aws_s3_bucket_public_access_block.s3_bucket_public_access_block
     ]
  bucket = aws_s3_bucket.s3_bucket.id
  acl    = "public-read"
  
}

resource "aws_s3_bucket_policy" "public_read" {
  depends_on = [aws_s3_bucket.s3_bucket]

  bucket = aws_s3_bucket.s3_bucket.bucket

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.s3_bucket.arn}/*"
      }
    ]
  })
}

resource "aws_s3_bucket_object" "index" {
  bucket = aws_s3_bucket.s3_bucket.id
  key    = "index.html"
  source = "index.html"
  content_type = "text/html"  
}

resource "aws_s3_bucket_object" "style" {
  bucket = aws_s3_bucket.s3_bucket.id
  key    = "styles.css"
  source = "styles.css"
  content_type = "text/css"  
}

resource "aws_s3_bucket_object" "script" {
  bucket = aws_s3_bucket.s3_bucket.id
  key    = "script.js"
  source = "script.js"
  content_type = "application/javascript"  
}

resource "aws_s3_bucket_website_configuration" "website" {
  bucket = aws_s3_bucket.s3_bucket.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
  
}