<div align="right">

[English](README.md) · **Bahasa Indonesia**

</div>

# Pacu: aplikasi sewa mobil sport

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)](#tech-stack)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white)](#tech-stack)
[![Provider](https://img.shields.io/badge/Provider-5C6BC0?style=flat-square)](#tech-stack)

Pacu adalah aplikasi sewa mobil sport mewah. Penyewa melihat mobil unggulan dan merek, menyaring, membuka mobil, memesannya dengan tanggal ambil dan kembali, lalu melihat riwayat pesanan dan notifikasi.

**Bentuk produk:** aplikasi seluler Android dan iOS dengan tema terang dan gelap. Ini studi UI dengan mobil contoh, bukan layanan sewa.

## Daftar isi

- [Tangkapan layar](#tangkapan-layar)
- [Latar belakang](#latar-belakang)
- [Fitur](#fitur)
- [Arsitektur](#arsitektur)
- [Tech stack](#tech-stack)
- [Pengujian](#pengujian)
- [Status](#status)
- [Memulai](#memulai)
- [Penulis](#penulis)

## Tangkapan layar

|   |   |   |
|---|---|---|
| <img src="assets/img/car1.png" alt="Pacu 1" width="200" /> | <img src="assets/img/detailImg.png" alt="Pacu 2" width="200" /> | <img src="assets/img/bookCarImg.png" alt="Pacu 3" width="200" /> |

## Latar belakang

Aplikasi sewa harus menunjukkan ketersediaan dan tanggal dengan jelas sebelum meminta pemesanan. Proyek ini melatih alur itu dengan pemilih tanggal-waktu, halaman filter, dan Provider untuk tema dan state pemesanan.

## Fitur

**Jelajah**
- Beranda dengan mobil unggulan dan semua merek.
- Halaman merek dan halaman filter.
- Detail mobil dengan ketersediaan.

**Pemesanan**
- Pesan mobil dengan tanggal ambil dan kembali.
- Konfirmasi, riwayat, dan pengingat pemesanan.

**Akun**
- Profil, ubah profil, dan pengaturan dengan mode gelap dan bahasa.
- Notifikasi, bantuan, dan konfirmasi keluar.

## Arsitektur

```mermaid
flowchart LR
    U["Pengguna"] --> S["Layar Flutter"]
    S --> W["Widget dan tema bersama"]
    S --> D["Data contoh di Dart<br/>tanpa back end"]
```

## Tech stack

| Lapisan | Teknologi |
| --- | --- |
| Bahasa dan framework | Flutter, Dart (SDK `>=3.1.3 <4.0.0`) |
| Manajemen state | Provider |
| Antarmuka | Google Fonts, responsive_sizer, flutter_svg, cached_network_image, intl |
| Animasi | animate_do |

## Pengujian

Belum ada tes proyek. Satu-satunya tes adalah tes counter bawaan `flutter create`, dan tidak sesuai dengan aplikasi ini.

## Status

Proyek slicing UI untuk latihan dan portofolio. Layar memakai data contoh statis: tidak ada back end, login sungguhan, atau pembayaran, dan kodenya belum siap produksi.

## Memulai

### Prasyarat

- Flutter 3.13 atau rilis 3.x yang lebih baru (Dart SDK `>=3.1.3 <4.0.0`)

### Menjalankan

```bash
git clone https://github.com/Rizky28eka/pacu.git
cd pacu
flutter pub get
flutter run
```

## Penulis

**Rizky Eka Haryadi**  
[GitHub](https://github.com/Rizky28eka) · [LinkedIn](https://www.linkedin.com/in/rizky28eka/) · [Portfolio](https://heyeka.io)
