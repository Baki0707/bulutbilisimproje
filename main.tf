terraform {
  required_version = ">= 1.10"

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 4.0"
    }
  }

  # State dosyası R2'deki "opentofu-state" kovasında durur.
  # R2 adresi hesap kimliğini içerdiği için koda yazılmaz;
  # AWS_ENDPOINT_URL_S3 ortam değişkeninden okunur.
  backend "s3" {
    bucket                      = "opentofu-state"
    key                         = "terraform.tfstate"
    region                      = "auto"
    use_lockfile                = true
    use_path_style              = true
    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true
  }
}

variable "cloudflare_account_id" {
  type      = string
  sensitive = true
}

provider "cloudflare" {}

# 1. Kaynak: KV Namespace
resource "cloudflare_workers_kv_namespace" "demo_kv" {
  account_id = var.cloudflare_account_id
  title      = "opentofu-demo-kv"
}

# 2. Kaynak: Worker Script (KV'ye bağlı)
resource "cloudflare_worker_script" "demo_worker" {
  account_id = var.cloudflare_account_id
  name       = "opentofu-demo-worker"
  content    = file("${path.module}/worker.js")
  module     = true

  kv_namespace_binding {
    name         = "MY_KV"
    namespace_id = cloudflare_workers_kv_namespace.demo_kv.id
  }
}
