# CONTEXT.md — template-proposal-TA

> Baseline context untuk AI/agent yang bekerja di folder ini. README.md ditujukan untuk manusia (cara pakai singkat); file ini ditujukan untuk AI — peta struktur, aturan edit, dan checklist tugas yang sering diminta, supaya tidak perlu menebak-nebak ulang tiap sesi.

## 1. Apa ini

Template [Typst](https://typst.app) untuk **Proposal Tugas Akhir S-1** — Institut Teknologi Sepuluh Nopember (ITS). Kode MK default `EF234702` (sesuaikan di `data.yaml` kalau beda departemen/prodi).

- **Bilingual**: halaman judul, lembar pengesahan, dan abstrak dicetak dua kali — ID lalu EN.
- Cakupan isi: hanya BAB 1–3 (Pendahuluan, Tinjauan Pustaka, Metodologi) — dokumen ini untuk proposal/seminar proposal, bukan laporan akhir, jadi tidak ada Kata Pengantar, Biodata Penulis, maupun pernyataan orisinalitas/AI.
- Acuan resmi: `references/PEDOMAN-PENYUSUNAN-TUGAS-AKHIR-2022-ITS.pdf` dan `references/Template-Proposal-TA.docx` / `.pdf`.

## 2. Aturan paling penting (baca ini dulu)

1. **`data.yaml` adalah satu-satunya sumber data identitas** — judul (ID+EN), mahasiswa, pembimbing, ko-pembimbing, penguji, institusi, tahun/bulan/tanggal.
2. **Jangan ubah `main.typ` dan isi folder `template/`** kecuali diminta eksplisit.
3. Penanda di baris komentar atas file `content/`: `// AUTO` (jangan diubah), `// WAJIB EDIT` (harus diisi — abstrak, bab), `// OPSIONAL EDIT` (daftar singkatan/simbol, lampiran).
4. `ko-pembimbing` boleh `[]` jika tidak ada ko-pembimbing — jangan hapus key.
5. Path gambar di `content/chapters/*.typ` relatif dari `template/`, selalu diawali `../assets/...`.

## 3. Struktur direktori beranotasi

```
main.typ                          AUTO  — orchestrator dokumen, jangan diubah
data.yaml                         WAJIB EDIT — semua metadata proposal
daftar-pustaka.bib                sumber sitasi BibTeX
typst.toml                        metadata paket Typst

content/
  01-halaman-judul.typ            AUTO — halaman judul dalam (putih), ID & EN
  02-lembar-pengesahan.typ        AUTO — ID & EN, dari data.yaml
  03-abstrak.typ                  WAJIB EDIT — abstrak ID+EN (200–400 kata) + kata kunci
  04-daftar-isi.typ               AUTO — otomatis dari heading
  05-daftar-gambar.typ            AUTO — otomatis dari #gambar()
  06-daftar-tabel.typ             AUTO — otomatis dari figure tabel
  07-daftar-kode-semu.typ         AUTO — otomatis dari #kode-semu()
  08-daftar-kode-sumber.typ       AUTO — otomatis dari #kode-sumber()
  09-daftar-singkatan.typ         OPSIONAL EDIT — tambah/hapus baris
  10-daftar-simbol.typ            OPSIONAL EDIT — tambah/hapus baris
  11-daftar-pustaka.typ           AUTO — dari daftar-pustaka.bib
  12-lampiran.typ                 OPSIONAL EDIT — hapus/ganti sesuai kebutuhan
  chapters/
    01-bab1.typ                   WAJIB EDIT — BAB 1: Pendahuluan
    02-bab2.typ                   WAJIB EDIT — BAB 2: Tinjauan Pustaka
    03-bab3.typ                   WAJIB EDIT — BAB 3: Metodologi

template/                         AUTO — engine tata letak, jangan diubah
  template.typ, lib.typ, helpers.typ, gambar.typ, kode-sumber.typ, kode-semu.typ,
  timeline-table.typ, allow-table-break.typ, halaman-kosong.typ, headz.typ,
  entry-fields.typ, toc-entry-fn.typ

assets/
  brand/                          logo ITS
  figures/                        gambar penulis (ada contoh: design-thinking-process.jpg,
                                   foto-penulis.png, ttd-shutterstock.png)

references/
  PEDOMAN-PENYUSUNAN-TUGAS-AKHIR-2022-ITS.pdf   pedoman resmi tertinggi — rujuk ke sini
  Template-Proposal-TA.docx / .pdf              acuan format resmi
```

> Catatan: tidak ada `content/00-...` — penomoran mulai dari `01-halaman-judul.typ`. Proposal tidak pakai sampul biru terpisah, hanya halaman judul putih.

## 4. Skema `data.yaml`

Struktur **bilingual** — field teks berpasangan `id`/`en`:

```yaml
print-ready: true                  # true: margin cermin + halaman kosong; false: soft copy

kode-mk: "EF234702"

judul: { id: "...", en: "..." }

mahasiswa: { nama, nrp }

pembimbing: { nama, nip }
ko-pembimbing:                     # boleh [] jika tidak ada
  - { nama, nip }

penguji:                           # array, bisa lebih dari satu
  - nama: "..."
    label: { id: "Penguji", en: "Examiner 1" }

institusi:
  prodi:      { id, en }
  departemen: { id, en }
  fakultas:   { id, en }
  nama: "Institut Teknologi Sepuluh Nopember"
  kota: "Surabaya"

tahun: "..."
bulan: { id, en }
tanggal: "..."
```

## 5. Konvensi penulisan konten (helper functions, auto-import di tiap bab)

| Fungsi | Kegunaan |
|---|---|
| `#gambar(...)` | Sisipkan gambar + caption + label otomatis → masuk Daftar Gambar |
| `#kode-sumber(...)` | Blok kode sumber + syntax highlight → masuk Daftar Kode Sumber |
| `#kode-semu(...)` | Blok pseudocode/algoritma → masuk Daftar Kode Semu |
| `#timeline-table(...)` | Tabel jadwal (Gantt-style) — cocok untuk BAB 3 Metodologi (rencana kegiatan) |
| `#allow-table-break[...]` | Tabel panjang yang boleh terpotong antar halaman |
| `@kunci-sitasi` | Sitasi pustaka dari `daftar-pustaka.bib`, format `template/its-apa.csl` |

## 6. Urutan halaman & penomoran

| Bagian | Penomoran |
|---|---|
| Halaman Judul | — (tanpa nomor) |
| Lembar Pengesahan, Abstrak, Daftar-daftar | Romawi kecil (i, ii, iii…) |
| BAB 1 – BAB 3, Daftar Pustaka, Lampiran | Arab (1, 2, 3…) |

## 7. Alur kerja standar

1. Edit `data.yaml` dengan data proposal asli.
2. Tulis `content/03-abstrak.typ` (ID+EN).
3. Tulis `content/chapters/01-bab1.typ` s.d. `03-bab3.typ`.
4. Isi `daftar-pustaka.bib` dan `content/12-lampiran.typ` jika perlu.
5. Taruh gambar di `assets/figures/`.
6. Compile:
   ```bash
   typst compile main.typ
   typst compile main.typ NamaLengkap-NRP-ProposalTA.pdf
   typst watch main.typ
   ```

## 8. Checklist tugas umum yang sering diminta ke AI

- **"Isi Bab N"** → edit `content/chapters/0N-babN.typ` saja (hanya ada BAB 1–3 di proposal ini).
- **"Tambah bab baru"** (jarang untuk proposal, tapi mungkin diminta) → buat `content/chapters/04-bab4.typ`, tambahkan `#include` di `main.typ` setelah BAB 3.
- **"Ganti nama/pembimbing/penguji/judul"** → edit `data.yaml`, bukan `content/`.
- **"Mahasiswa tidak punya ko-pembimbing"** → set `ko-pembimbing: []`, jangan hapus key.
- **"Compile ke PDF"** → `typst compile main.typ`.
- **"Tambah rencana jadwal penelitian"** → pakai `#timeline-table(...)` di BAB 3.

## 9. Batasan untuk AI

- Jangan ubah file bertanda `// AUTO` kecuali user eksplisit minta ubah layout/struktur bab.
- Jangan hardcode data yang semestinya berasal dari `data.yaml`.
- Jangan commit/push tanpa diminta — ini repo git sendiri.
- Untuk pertanyaan format resmi, rujuk `references/PEDOMAN-PENYUSUNAN-TUGAS-AKHIR-2022-ITS.pdf` sebagai sumber kebenaran tertinggi.
