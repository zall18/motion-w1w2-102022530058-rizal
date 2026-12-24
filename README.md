# Kedai Sela — Katalog Favorit Mini

Tugas Week 1 & 2 Flutter: halaman statis katalog favorit mini yang seluruh datanya bersumber dari model data Dart.

## Identitas

| Keterangan | Detail |
| --- | --- |
| **Nama Lengkap** | Muhamad Rizal Fikri |
| **NIM** | 102022530058 |
| **Tema yang Dipilih** | Katalog Favorit Mini |

## Deskripsi Singkat Aplikasi

**Kedai Sela** adalah aplikasi 1 halaman statis bertema katalog kedai kopi seduh manual dan roti panggang harian dengan desain editorial *flat* tanpa gradasi. Seluruh teks, kategori, angka statistik, dan daftar menu ditampilkan langsung dari model data Dart (`StoreProfile`, `CategoryStyle`, `CatalogItem`, dan `CatalogCopy`) bukan teks mentah di dalam widget UI.

Halaman tersusun dari atas ke bawah dalam 4 bagian utama di dalam `MaterialApp`, `Scaffold`, `SafeArea`, dan `SingleChildScrollView`:

1. **Header Kedai**: Banner lokal (`Image.asset`), nama kedai, tahun berdiri, tagline, lokasi, serta bio opsional (`String? bio`).
2. **Statistik (3 Kolom)**: Baris `Row` berisi 3 `Column` untuk jumlah menu kurasi, rata-rata rating, dan rata-rata harga yang dihitung otomatis menggunakan operasi aritmatika dari `List<CatalogItem>`.
3. **Daftar Item Favorit (4 Kartu)**: Dirender memakai perulangan `for` dengan ikon & warna kategori dari `Map<String, CategoryStyle>`, catatan rasa opsional (`String? tastingNote` dengan fallback `??`), label rekomendasi dan status stok dinamis hasil percabangan (`if / else`), serta tombol aksi (`OutlinedButton`) yang mencetak log via `debugPrint`.
4. **Tombol Aksi Utama**: 1 tombol `ElevatedButton` di bagian bawah halaman untuk aksi pemesanan paket kurasi.

## Screenshot Hasil Tampilan

> Letakkan file screenshot dari emulator atau perangkat fisik di `screenshots/preview.png` (atau sesuaikan nama filenya di bawah ini).

![Tampilan Aplikasi Kedai Sela](screenshots/preview.png)
