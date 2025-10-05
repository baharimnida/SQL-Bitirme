CREATE DATABASE bitirme_projesi;
GO
USE bitirme_projesi;
GO
IF OBJECT_ID('dbo.Siparis_Detay','U') IS NOT NULL DROP TABLE dbo.Siparis_Detay;
IF OBJECT_ID('dbo.Siparis','U') IS NOT NULL DROP TABLE dbo.Siparis;
IF OBJECT_ID('dbo.Urun','U') IS NOT NULL DROP TABLE dbo.Urun;
IF OBJECT_ID('dbo.Musteri','U') IS NOT NULL DROP TABLE dbo.Musteri;
IF OBJECT_ID('dbo.Satici','U') IS NOT NULL DROP TABLE dbo.Satici;
IF OBJECT_ID('dbo.Kategori','U') IS NOT NULL DROP TABLE dbo.Kategori;
CREATE TABLE dbo.Kategori (
  id INT IDENTITY(1,1) PRIMARY KEY,
  ad NVARCHAR(80) NOT NULL UNIQUE
);
CREATE TABLE dbo.Satici (
  id INT IDENTITY(1,1) PRIMARY KEY,
  ad NVARCHAR(100) NOT NULL,
  adres NVARCHAR(200)
);
CREATE TABLE dbo.Musteri (
  id INT IDENTITY(1,1) PRIMARY KEY,
  ad NVARCHAR(50) NOT NULL,
  soyad NVARCHAR(50) NOT NULL,
  email NVARCHAR(100) NOT NULL UNIQUE,
  sehir NVARCHAR(50),
  kayit_tarihi DATE DEFAULT GETDATE()
);
CREATE TABLE dbo.Urun (
  id INT IDENTITY(1,1) PRIMARY KEY,
  ad NVARCHAR(100) NOT NULL,
  fiyat DECIMAL(10,2) NOT NULL CHECK (fiyat >= 0),
  stok INT NOT NULL CHECK (stok >= 0),
  kategori_id INT NOT NULL FOREIGN KEY REFERENCES dbo.Kategori(id),
  satici_id INT NOT NULL FOREIGN KEY REFERENCES dbo.Satici(id)
);
CREATE TABLE dbo.Siparis (
  id INT IDENTITY(1,1) PRIMARY KEY,
  musteri_id INT NOT NULL FOREIGN KEY REFERENCES dbo.Musteri(id),
  tarih DATETIME DEFAULT GETDATE(),
  toplam_tutar DECIMAL(12,2) CHECK (toplam_tutar >= 0),
  odeme_turu NVARCHAR(50) CHECK (odeme_turu IN ('kart','kapida','havale'))
);
CREATE TABLE dbo.Siparis_Detay (
  id INT IDENTITY(1,1) PRIMARY KEY,
  siparis_id INT NOT NULL FOREIGN KEY REFERENCES dbo.Siparis(id),
  urun_id INT NOT NULL FOREIGN KEY REFERENCES dbo.Urun(id),
  adet INT NOT NULL CHECK (adet > 0),
  fiyat DECIMAL(10,2) NOT NULL CHECK (fiyat >= 0)
);
ALTER TABLE dbo.Siparis_Detay
ADD CONSTRAINT UQ_SiparisDetay UNIQUE (siparis_id, urun_id);

INSERT INTO dbo.Kategori(ad) VALUES
 (N'Elektronik'),
 (N'Giyim'),
 (N'Kitap'),
 (N'Ev & Yaþam'),
 (N'Spor');
INSERT INTO dbo.Satici(ad, adres) VALUES
 (N'TechnoShop',  N'Ýstanbul'),
 (N'ModaMax',     N'Ýzmir'),
 (N'KitapDeryasý',N'Ankara'),
 (N'EvPlus',      N'Bursa'),
 (N'FitStore',    N'Antalya');
INSERT INTO dbo.Musteri(ad, soyad, email, sehir)
VALUES
 (N'Ayþe', N'Yýlmaz', N'ayse@example.com',   N'Ýstanbul'),
 (N'Mehmet',N'Demir', N'mehmet@example.com', N'Ankara'),
 (N'Zeynep',N'Kaya',  N'zeynep@example.com', N'Ýzmir'),
 (N'Alper',   N'Kesmer', N'alper@example.com',  N'Bursa'),
 (N'Elif',  N'Öztürk',N'elif@example.com',   N'Antalya'),
 (N'Can',   N'Aydýn', N'can@example.com',    N'Adana'),
 (N'Ece',   N'Aksoy', N'ece@example.com',    N'Trabzon'),
 (N'Mert',  N'Aslan', N'mert@example.com',   N'Samsun');
INSERT INTO dbo.Urun(ad, fiyat, stok, kategori_id, satici_id) VALUES
 (N'Kulaklýk X',        750.00, 100, 1, 1), 
 (N'USB-C Kablo',        89.90, 300, 1, 1),
 (N'Tiþört Basic',      199.90, 200, 2, 2),  
 (N'Kot Pantolon',      499.00, 120, 2, 2),
 (N'Roman A',            95.50, 150, 3, 3),  
 (N'Kahve Bardaðý 6lý', 129.00,  90, 4, 4), 
 (N'LED Masa Lambasý',  249.00,  80, 4, 4),
 (N'Yoga Matý',         249.00, 100, 5, 5), 
 (N'Dambýl 5kg',        299.00,  70, 5, 5),
 (N'Futbol Topu',       199.00, 110, 5, 5);
INSERT INTO dbo.Siparis(musteri_id, toplam_tutar, odeme_turu)
VALUES ( 2 , 750.00, N'kart');

SELECT TOP(1) id FROM dbo.Siparis ORDER BY id DESC;
INSERT INTO dbo.Siparis_Detay(siparis_id, urun_id, adet, fiyat)
VALUES
 ( 1, 1, 1, 750.00 );

 INSERT INTO dbo.Siparis(musteri_id, toplam_tutar, odeme_turu)
VALUES ( 5 , 89.90, N'havale');
 INSERT INTO dbo.Siparis(musteri_id, toplam_tutar, odeme_turu)
VALUES ( 5 , 95.50, N'havale');

SELECT TOP(1) id FROM dbo.Siparis ORDER BY id DESC;
INSERT INTO dbo.Siparis_Detay(siparis_id, urun_id, adet, fiyat)
VALUES
 ( 2, 2, 1, 89.90 ),
 ( 3, 5, 2, 95.50 );
 INSERT INTO dbo.Siparis(musteri_id, toplam_tutar, odeme_turu)
VALUES ( 3 , 199.90, N'kart');
INSERT INTO dbo.Siparis(musteri_id, toplam_tutar, odeme_turu)
VALUES ( 4 , 249.00, N'kapida');
INSERT INTO dbo.Siparis(musteri_id, toplam_tutar, odeme_turu)
VALUES ( 2 , 129.00, N'kart');

SELECT TOP(1) id FROM dbo.Siparis ORDER BY id DESC;
INSERT INTO dbo.Siparis_Detay(siparis_id, urun_id, adet, fiyat)
VALUES
 ( 4, 3, 1, 199.90 );
SELECT TOP(1) id FROM dbo.Siparis ORDER BY id DESC;
INSERT INTO dbo.Siparis_Detay(siparis_id, urun_id, adet, fiyat)
VALUES
 ( 5, 7, 1, 249.00 );
SELECT TOP(1) id FROM dbo.Siparis ORDER BY id DESC;
INSERT INTO dbo.Siparis_Detay(siparis_id, urun_id, adet, fiyat)
VALUES
 ( 6, 6, 1, 129.00 );

UPDATE s
SET s.toplam_tutar = t.sum_tutar
FROM dbo.Siparis s
JOIN (
  SELECT sd.siparis_id, SUM(sd.adet * sd.fiyat) AS sum_tutar
  FROM dbo.Siparis_Detay sd
  GROUP BY sd.siparis_id
) t ON t.siparis_id = s.id;

UPDATE u
SET u.stok = u.stok - x.sold
FROM dbo.Urun u
JOIN (
  SELECT urun_id, SUM(adet) AS sold
  FROM dbo.Siparis_Detay
  GROUP BY urun_id
) x ON x.urun_id = u.id;

SELECT s.id AS siparis_no,
       CONVERT(date, s.tarih) AS tarih,
       m.ad + N' ' + m.soyad AS musteri,
       u.ad AS urun,
       sd.adet,
       sd.fiyat,
       sd.adet * sd.fiyat AS satir_toplam,
       s.toplam_tutar AS siparis_toplami
FROM dbo.Siparis s
JOIN dbo.Musteri m ON m.id = s.musteri_id
JOIN dbo.Siparis_Detay sd ON sd.siparis_id = s.id
JOIN dbo.Urun u ON u.id = sd.urun_id
ORDER BY s.id, sd.id;

UPDATE dbo.Musteri SET sehir = N'Giresun' WHERE email = N'alper@example.com';
UPDATE dbo.Musteri SET soyad = N'Elmas' WHERE email = N'ece@example.com';


DELETE FROM dbo.Siparis
WHERE id = 7 AND musteri_id = 2 AND toplam_tutar = 129.00 ;

TRUNCATE TABLE dbo.Siparis_Detay;

--En çok sipariþ veren 5 müþteri.
SELECT TOP (5)
       m.id,
       m.ad + N' ' + m.soyad AS musteri,
       COUNT(s.id) AS siparis_sayisi
FROM dbo.Musteri m
LEFT JOIN dbo.Siparis s ON s.musteri_id = m.id
GROUP BY m.id, m.ad, m.soyad
ORDER BY siparis_sayisi DESC, musteri;

--En çok satýlan ürünler.
SELECT
  u.id,
  u.ad AS urun,
  SUM(sd.adet) AS toplam_adet
FROM dbo.Urun u
JOIN dbo.Siparis_Detay sd ON sd.urun_id = u.id
GROUP BY u.id, u.ad
ORDER BY toplam_adet DESC, urun;

--En yüksek cirosu olan satýcýlar.
SELECT
  sa.id,
  sa.ad AS satici,
  SUM(sd.adet * sd.fiyat) AS ciro
FROM dbo.Satici sa
JOIN dbo.Urun u           ON u.satici_id = sa.id
JOIN dbo.Siparis_Detay sd ON sd.urun_id   = u.id
GROUP BY sa.id, sa.ad
ORDER BY ciro DESC, satici;

--Þehirlere göre müþteri sayýsý.
SELECT
  m.sehir,
  COUNT(*) AS musteri_sayisi
FROM dbo.Musteri m
GROUP BY m.sehir
ORDER BY musteri_sayisi DESC, m.sehir;

--Kategori bazlý toplam satýþlar.
SELECT
  k.ad AS kategori,
  SUM(sd.adet * sd.fiyat) AS toplam_satis
FROM dbo.Kategori k
JOIN dbo.Urun u           ON u.kategori_id = k.id
JOIN dbo.Siparis_Detay sd ON sd.urun_id    = u.id
GROUP BY k.ad
ORDER BY toplam_satis DESC, kategori;

--Aylara göre sipariþ sayýsý.
SELECT
  DATEFROMPARTS(YEAR(s.tarih), MONTH(s.tarih), 1) AS ay,
  COUNT(*) AS siparis_sayisi
FROM dbo.Siparis s
GROUP BY DATEFROMPARTS(YEAR(s.tarih), MONTH(s.tarih), 1)
ORDER BY ay;

--Sipariþlerde müþteri bilgisi + ürün bilgisi + satýcý bilgisi.
SELECT
  s.id AS siparis_no,
  CONVERT(date, s.tarih) AS tarih,
  m.ad + N' ' + m.soyad AS musteri,
  u.ad AS urun,
  sa.ad AS satici,
  sd.adet,
  sd.fiyat,
  (sd.adet * sd.fiyat) AS satir_toplam,
  s.toplam_tutar AS siparis_toplami
FROM dbo.Siparis s
JOIN dbo.Musteri m      ON m.id = s.musteri_id
JOIN dbo.Siparis_Detay sd ON sd.siparis_id = s.id
JOIN dbo.Urun u         ON u.id = sd.urun_id
JOIN dbo.Satici sa      ON sa.id = u.satici_id
ORDER BY s.id, sd.id;

--Hiç satýlmamýþ ürünler.
SELECT
  u.id,
  u.ad AS urun,
  k.ad AS kategori,
  sa.ad AS satici
FROM dbo.Urun u
LEFT JOIN dbo.Siparis_Detay sd ON sd.urun_id = u.id
JOIN dbo.Kategori k ON k.id = u.kategori_id
JOIN dbo.Satici  sa ON sa.id = u.satici_id
WHERE sd.urun_id IS NULL
ORDER BY urun;

--Hiç sipariþ vermemiþ müþteriler.
SELECT
  m.id,
  m.ad + N' ' + m.soyad AS musteri,
  m.sehir,
  m.email
FROM dbo.Musteri m
LEFT JOIN dbo.Siparis s ON s.musteri_id = m.id
WHERE s.id IS NULL
ORDER BY musteri;
