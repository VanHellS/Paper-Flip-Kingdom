# Paper Flip Kingdom (v1.0)

**Proyek Akhir Mata Kuliah Komputer Grafis**  
Fakultas Ilmu Komputer (FILKOM) — Universitas Brawijaya

## Anggota Tim — Assalamualaikum M7
* **Ketua Tim:** M. Farhan Zaky (`245150207111041`)
* **Anggota 1:** Ahmad Mustiko W. (`245150207111040`)

---

## Deskripsi Gim
**Paper Flip Kingdom** adalah gim 2D bergenre *endless runner* bertema dunia kerajaan buku tulis dan ilustrasi krayon. Pemain mengendalikan seorang ksatria kertas yang berlari melintasi arena buku catatan dan harus menghindari berbagai rintangan (duri statis, rintangan berputar, serta misil pesawat kertas) sembari mengumpulkan koin bintang sebanyak mungkin.

Mekanik utama gim ini adalah **Gravity Flip** (pembalikan arah gravitasi secara instan), di mana pemain berpindah lintasan antara lantai bawah dan langit-langit atas untuk bertahan hidup.

---

## Implementasi Konsep Komputer Grafis
* **Transformasi Geometri 2D:**
  * **Translasi:** Pergerakan kontinu rintangan, koin, dan efek *parallax* latar belakang sepanjang sumbu-X.
  * **Rotasi:** Perputaran rintangan duri pada poros tengah arena dan animasi putaran koin bintang.
  * **Refleksi:** Pembalikan skala vertikal (`scale.y`) pada karakter saat arah gravitasi dibalik.
* **Manajemen Viewport & Layering (Z-Ordering):**
  * Pengaturan urutan kedalaman visual menggunakan `Z-Index` (latar belakang *parallax*, pijakan lantai/langit-langit, karakter, rintangan, hingga lapisan HUD skor).
  * *Procedural spawning* di luar batas kanan *viewport* dan pembersihan memori (*clipping* / `queue_free()`) saat objek keluar dari batas kiri layar.

---

## Kontrol Permainan
| Tombol | Fungsi |
| :--- | :--- |
| **Klik Kiri Mouse / Spasi / Panah Atas** | Membalik arah gravitasi (pindah antara lantai & langit-langit) |
| **R** | Mengulang permainan saat kondisi *Game Over* |
| **Mouse** | Navigasi tombol pada *Main Menu* (`Play`, `Credits`, `Quit`) |

---

## Cara Menjalankan Proyek
1. **Clone atau Unduh Repositori:** Unduh repositori ini sebagai ZIP lalu ekstrak ke komputer lokal.
2. **Buka di Godot Engine 4:** Jalankan **Godot Engine 4.7.2** (atau versi Godot 4 yang kompatibel), klik **Import**, lalu pilih file `project.godot` di dalam folder proyek.
3. **Jalankan Gim:** Tekan tombol **F5** (*Run Project*) di dalam editor Godot.

---

## Aset & Referensi
* **Engine:** Godot Engine 4 (GDScript)
* **Aset Visual:** Ilustrasi kustom bergaya gambar tangan / buku tulis.
* **Aset Audio:** Musik latar (BGM) dan efek suara (SFX) bebas royalti (*Pixabay Audio / Freesound / Kenney.nl*).
