# Rota Kamp — 2 Dakikalık Demo Akışı

Bu rehber, uygulamayı Android emülatör veya fiziksel cihazda sunarken izlenebilecek kısa gösterim sırasını özetler.

1. **Ana Sayfa (0:00 – 0:20)**
   - Uygulamayı aç. Üstte `Rota Kamp` başlığını ve boş sepet ikonunu göster.
   - “Bir sonraki rotana hazırlan.” alt başlığını, yerel kamp banner'ını, 4 kategoriyi ve JSON'dan yüklenen “Öne çıkan ekipmanlar” ızgarasını göster.
2. **Kategori Geçişi (0:20 – 0:35)**
   - Ana sayfada **Barınma** kategorisine dokun.
   - Ürün listesi ekranının `Route Arguments` ile doğrudan **Barınma** filtresi seçili açıldığını (3 ürün) göster.
3. **Arama ve Birleşik Filtre (0:35 – 0:55)**
   - Barınma seçiliyken arama kutusuna `çadır` (veya büyük harfle `ÇADIR`) yaz.
   - Yalnızca iki koşulu sağlayan 2 çadırın (`Rota Duo Çadır`, `Zirve Trio Çadır`) listelendiğini, sonucun güncellendiğini göster.
   - `Filtreleri sıfırla` ile 12 ürünün tamamına dön.
4. **Ürün Detayı ve Route Arguments (0:55 – 1:15)**
   - **Rota Duo Çadır** kartına dokun.
   - Büyük ürün görselini, açıklamayı, JSON'dan gelen teknik özellikleri ve altta sabit fiyat + `Sepete ekle` çubuğunu göster.
5. **Sepete Ekleme, Adet ve Toplam Kontrolü (1:15 – 1:45)**
   - `Sepete ekle` butonuna iki kez bas; rozetin `2` olduğunu ve SnackBar'daki `Sepete git` eylemini göster.
   - Geri dönüp **Patika Kafa Feneri** ürününden 1 adet ekle → rozet `3`, sepete girince toplam `7.597,00 TL`.
   - Çadır adedini 1 azalt → rozet `2`, toplam `4.098,00 TL`.
   - Feneri silme ikonuyla kaldır → rozet `1`, toplam `3.499,00 TL`.
6. **Deneme Alışverişi ve Boş Sepet (1:45 – 2:00)**
   - `Alışverişi simüle et` butonuna dokun; bunun eğitim amaçlı bir deneme olduğunu belirten onay diyaloğunu onayla.
   - Sepetin sıfırlandığını, “Sepetin henüz boş” ekranını ve `Ürünleri keşfet` butonunun çalıştığını göster.
