# Altyapının kodla kurulması

ÇOMÜ Çanakkale Teknik Bilimler MYO, Bulut Bilişim (BLG-21017), 11. hafta uygulama projesi.

Bir Cloudflare Worker ile ona bağlı bir Workers KV ad alanı OpenTofu ile tanımlanır. Bütün değişiklikler GitHub üzerinden yürür:

| Ne zaman | Ne olur |
| --- | --- |
| Pull request açılınca | `tofu plan` çalışır, sonuç PR'a yorum olarak yazılır. Hiçbir kaynak değişmez. |
| PR `main` dalına birleştirilince | `tofu apply` çalışır, kaynaklar Cloudflare'de kurulur ya da güncellenir. |
| İş akışı elle çalıştırılınca | Gerçek kaynaklar kodla karşılaştırılır. Elle yapılmış bir değişiklik varsa çalıştırma özetinde "Sapma bulundu" yazar. |

## Dosyalar

| Dosya | Görevi |
| --- | --- |
| `main.tf` | Kaynakların tanımı ve state ayarı |
| `worker.js` | Worker'ın kodu |
| `.github/workflows/opentofu.yml` | Plan, uygulama ve sapma denetimi |
| `.terraform.lock.hcl` | Cloudflare eklentisinin sabitlenen sürümü |
| `docs/mimari-sema.drawio` | Mimari şema (diagrams.net) |

## Kurulum

1. Cloudflare'de `opentofu-state` adlı bir R2 kovası açın. R2 anahtarını yalnız bu kovaya, "Object Read & Write" yetkisiyle verin.
2. İki yetkili bir Cloudflare API anahtarı oluşturun: Workers Scripts · Edit ve Workers KV Storage · Edit.
3. GitHub'da **Settings → Secrets and variables → Actions** sayfasına şu dört sırrı ekleyin:

   | Ad | Görevi |
   | --- | --- |
   | `CLOUDFLARE_API_TOKEN` | Worker ve KV'yi yönetir |
   | `CLOUDFLARE_ACCOUNT_ID` | Kaynakların kurulacağı hesap |
   | `R2_ACCESS_KEY_ID` | State kovasına erişim |
   | `R2_SECRET_ACCESS_KEY` | State kovasına erişim |

4. Dosyaları ayrı bir dala gönderip `main` dalına PR açın, plan yorumunu okuyun, uygunsa birleştirin.

R2 aboneliği Cloudflare panelinde ödeme adımından geçilerek açılır. Ücretsiz payı aşan kullanım faturalandırılır.

## Sapma denetimi

**Actions → OpenTofu Cloudflare IaC → Run workflow** ile başlatılır. Sapmayı gidermek için son `main` çalıştırması **Re-run all jobs** ile yeniden çalıştırılır; `tofu apply` kaynağı koddaki hâline döndürür.

Panelden değiştirilen KV adı planda görünmez, çünkü kullanılan eklenti sürümü bu adı geri okumaz.
