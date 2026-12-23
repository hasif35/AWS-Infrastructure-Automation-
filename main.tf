module "networking" {
  source = "./modules/networking"

  environment         = var.environment
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
}

module "compute" {
  source = "./modules/compute"

  environment   = var.environment
  instance_type = var.instance_type
  ami_id        = var.ami_id

  vpc_id    = module.networking.vpc_id
  subnet_id = module.networking.public_subnet_ids[0]
}

# Generate unique S3 bucket suffix
resource "random_id" "bucket" {
  byte_length = 4
}

# S3 Bucket
resource "aws_s3_bucket" "project" {
  bucket        = "terraform-project03-${var.environment}-${random_id.bucket.hex}"
  force_destroy = true

  tags = {
    Name = "${var.environment}-project03-s3"
  }
}

# Block public access
resource "aws_s3_bucket_public_access_block" "project" {
  bucket = aws_s3_bucket.project.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "project" {
  bucket = aws_s3_bucket.project.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "project" {
  bucket = aws_s3_bucket.project.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
