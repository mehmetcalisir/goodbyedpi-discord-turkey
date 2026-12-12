# GoodbyeDPI: sadece Discord (Türkiye)

GoodbyeDPI'ın Türkiye sürümünü **yalnızca Discord için** çalıştıran betikler. DPI atlatma sadece `discord-listesi.txt` dosyasındaki alan adlarına uygulanır. Oyunlar (CS2, Steam vb.), bankacılık ve diğer siteler bu trafiğe hiç girmez. Böylece GoodbyeDPI açıkken başka uygulamalarda yaşanan bağlantı sorunları ortadan kalkar.

Bu depo GoodbyeDPI'ın kendisini içermez. Programın Türkiye sürümünün yanına koyulan küçük betiklerden oluşur.

## Kurulum

1. GoodbyeDPI'ın Türkiye sürümünü indirin ve bir klasöre çıkarın: [cagritaskn/GoodbyeDPI-Turkey](https://github.com/cagritaskn/GoodbyeDPI-Turkey/releases/latest) (`goodbyedpi-0.2.3rc3-turkey.zip`).
2. Bu deponun [son sürümündeki](../../releases/latest) ZIP'i indirin. İçindeki `calistir` ve `hizmet` klasörlerini ve `discord-listesi.txt` dosyasını, GoodbyeDPI klasörüne, `x86` ve `x86_64` klasörlerinin yanına kopyalayın.

Klasör şöyle görünmeli:

```
goodbyedpi-0.2.3rc3-turkey\
├─ x86\
├─ x86_64\
├─ calistir\
├─ hizmet\
├─ discord-listesi.txt
└─ (Türkiye sürümünün kendi dosyaları)
```

## Kullanım

### Geçici olarak çalıştırmak (önerilen başlangıç)

`calistir` klasöründeki bir dosyaya çift tıklayın. Yönetici izni istenir. Pencere açık kaldığı sürece Discord çalışır; pencereyi kapatınca GoodbyeDPI durur.

Hangi ayarın sizin bağlantınızda çalıştığını bulmak için sırayla deneyin:

| Dosya | GoodbyeDPI ayarı |
|---|---|
| `sadece_discord_standart.cmd` | `-5 --set-ttl 5` + DNS yönlendirme |
| `sadece_discord_alternatif1_superonline.cmd` | `--set-ttl 3` |
| `sadece_discord_alternatif2_superonline.cmd` | `-5` |
| `sadece_discord_alternatif3_superonline.cmd` | `--set-ttl 3` + DNS yönlendirme |
| `sadece_discord_alternatif4_superonline.cmd` | `-5` + DNS yönlendirme |
| `sadece_discord_alternatif5_superonline.cmd` | `-9` + DNS yönlendirme |
| `sadece_discord_alternatif6_superonline.cmd` | `-9` |

Ayarlar, Türkiye sürümünün kendi betikleriyle aynıdır. Tek fark, hepsine `--blacklist discord-listesi.txt` eklenmesidir. Superonline bağlantıda **Alternatif 4** ile denendi ve çalıştı.

"DNS yönlendirme" olan ayarlar, DNS sorgularını Yandex DNS'e (77.88.8.8, port 1253) yönlendirir. Bu yönlendirme, GoodbyeDPI'ın çalışma şekli gereği bütün DNS sorgularına uygulanır; listeyle sınırlı olan, DPI atlatma kısmıdır.

### Bilgisayar açılınca otomatik çalıştırmak

Çalışan ayarı bulduktan sonra `hizmet` klasöründeki aynı isimli `hizmet_kur_...` dosyasını çalıştırın. GoodbyeDPI arka planda Windows hizmeti olarak çalışır, pencere gerekmez.

- Kaldırmak için: `hizmet\hizmet_kaldir.cmd`
- Hizmet kurulduktan sonra klasörü taşımayın. Taşırsanız hizmeti yeniden kurun.
- Hizmet adı Türkiye sürümüyle aynıdır (`GoodbyeDPI`). Yeni kurulan, öncekinin yerine geçer.

## Listeye alan adı eklemek

`discord-listesi.txt` dosyasına her satıra bir alan adı yazın. Alt alan adları (ör. `cdn.discordapp.com`) otomatik olarak kapsanır. Değişiklikten sonra GoodbyeDPI'ı yeniden başlatın.

## Sorunlar

- **"Error opening filter" hatası:** Betikler, önceki çalıştırmadan kalan WinDivert sürücüsünü başlarken otomatik durdurur. Hata sürerse `hizmet\hizmet_kaldir.cmd` dosyasını çalıştırıp tekrar deneyin.
- **Kaspersky:** Türkiye sürümünün notunda belirtildiği gibi, Kaspersky yüklüyse GoodbyeDPI çalışmaz.
- **Discord tarayıcıda açılıp uygulamada açılmıyorsa:** Başka bir alternatifi deneyin.

## Teşekkür ve lisans

- [GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI): ValdikSS (Apache License 2.0)
- [GoodbyeDPI Türkiye sürümü](https://github.com/cagritaskn/GoodbyeDPI-Turkey): cagritaskn (Apache License 2.0)
- GoodbyeDPI, [WinDivert](https://github.com/basil00/WinDivert) kullanır (LGPLv3 / GPLv2).

Bu depodaki betikler Mehmet Çalışır tarafından hazırlanmıştır ve [Apache License 2.0](LICENSE) ile lisanslanmıştır.

Bu araç, internet erişimindeki DPI tabanlı engellemeleri aşmak için hazırlanmıştır. Kullanımdan doğan sorumluluk kullanıcıya aittir.
