# compute-runner

Runner CPU armada via GitHub Actions (repo publik — Actions gratis).

## Cara pakai

1. Tulis pekerjaanmu di `job/run.sh` (bash, jalan di `ubuntu-latest`).
   Taruh artefak hasil di folder `out/` bila ada.
2. `git push` — workflow `.github/workflows/compute.yml` terpicu otomatis
   setiap ada perubahan di `job/**` (atau jalankan manual lewat
   workflow_dispatch di tab Actions).
3. Hasil kembali sebagai commit **"compute result"** dari
   `github-actions[bot]` di branch yang sama: `job/output.log` berisi
   seluruh output job, plus isi `out/`. Ambil dengan `git pull`.

Job yang gagal tetap menghasilkan commit hasil — log-nya yang jadi bukti.

## Bawaan

`job/run.sh` bawaan adalah self-test: info runner (CPU/RAM/disk),
versi python3 + node, dan beban CPU terukur ±20 detik, ditutup baris
`SELFTEST OK`.
