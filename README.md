# Futbolcu ve Performans Veritabanı (`futbol_db`)

Futbol severler ve veri analiziyle ilgilenenler için futbolcuların piyasa değerlerini, sezonluk gol/asist istatistiklerini, takımlarını, ülkelerini ve pozisyonlarını ilişkisel bir yapıda incelemeyi sağlayan MySQL projesi.

## Veritabanı Yapısı

Projede 5 ilişkili tablo yer alır:

* **`ulkeler`**: Oyuncuların uyruk bilgileri (`Ulke_ID`, `Ulke_Adi`)

* **`takimlar`**: Kulüp bilgileri (`Takim_ID`, `Takim_Adi`, `Takim_Sehri`, `Takim_Kurulus_Yili`)

* **`pozisyonlar`**: Saha mevkileri (`Pozisyon_ID`, `Pozisyon_Adi`)

* **`futbolcular`**: Oyuncu bilgileri, piyasa değeri ve ilişki anahtarları

* **`istatistikler`**: Sezonluk maç, gol ve asist kayıtları

## İçerik

* **DDL & DML (`futbol_db.sql`)**: Tablo oluşturma betikleri ve örnek veriler.

* **Veri Temizleme**: `Piyasa_Degeri` alanındaki metin/virgül farklılıklarının temizlenmesi (`replace`, `trim`, `not regexp`) ve `decimal(10,2)` tipine dönüştürülmesi.

* **Analiz Sorguları**: En çok gol/asist yapan oyuncular, mevki bazlı listeler, gol katkısı sıralamaları, piyasa değeri analizleri ve `group by`, `having`, `union` içeren toplam 18 sorgu.

## Kurulum

1. MySQL / MySQL Workbench üzerinde `futbol_db.sql` dosyasını açın ve çalıştırın.

2. `futbol_db` veritabanı oluşturulduktan sonra analiz sorgularını sırasıyla test edebilirsiniz.

## Katkıda Bulunanlar

* Proje Geliştiricisi: Berkay724
* https://github.com/keremyl20
