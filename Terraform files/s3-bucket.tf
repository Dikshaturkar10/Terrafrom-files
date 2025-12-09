provider "aws" {
    region = "eu-north-1"
  
}

resource "aws_s3_bucket" "bucket1" {
  bucket = "diksha-turkar-s3-bucket"

tags = {
  name = "my-bucket"
  env = "dev"
}
}

## BLOCK PUBLIC ACCESS ---------->>>  

resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket = aws_s3_bucket.bucket1.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

##for acl we have to write multiple things 
## versioning 
resource "aws_s3_bucket_versioning" "my_version" {
  bucket = aws_s3_bucket.bucket1.id

  versioning_configuration {
    
    status = "Enabled"
  }
}

## to upload the data into bucket 

/* resource "aws_s3_bucket_object" "s3_object" {
    bucket =  "diksha-turkar-s3-bucket"
    key = "index.html"
    source = "C:/root/index.html"
  
}*/




