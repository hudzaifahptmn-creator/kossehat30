# KOSSEHAT 30 — Supabase + Vercel

Aplikasi React + Vite untuk menu sehat anak kos. Hosting: Vercel. Auth dan penyimpanan data pengguna: Supabase.

## 1. Buat proyek Supabase
1. Buat proyek di https://supabase.com/dashboard.
2. Buka Project Settings → API (atau Connect) dan salin Project URL serta publishable/anon key.
3. Buka SQL Editor, jalankan seluruh isi `supabase-schema.sql`.
4. Authentication → Providers → Email: aktifkan Email provider. Untuk uji coba, atur email confirmation sesuai kebutuhan.

## 2. Konfigurasi lokal
1. Salin `.env.example` menjadi `.env.local`.
2. Isi `VITE_SUPABASE_URL` dan `VITE_SUPABASE_ANON_KEY`.
3. Jalankan:

```bash
npm install
npm run dev
```

## 3. Deploy ke Vercel tanpa GitHub
1. Jalankan `npm install` dan `npm run build` untuk memastikan build lolos.
2. Buka https://vercel.com/new dan pilih opsi deploy/import project yang tersedia. Jika mengunggah langsung, gunakan folder proyek ini melalui Vercel CLI atau dashboard yang mendukung deployment folder.
3. Untuk Vercel CLI: `npm i -g vercel`, lalu dari folder proyek jalankan `vercel` dan ikuti instruksi.
4. Pada Vercel Project → Settings → Environment Variables, tambahkan `VITE_SUPABASE_URL` dan `VITE_SUPABASE_ANON_KEY` untuk Production, Preview, dan Development bila diperlukan.
5. Deploy ulang setelah menambahkan environment variables.

## 4. Fitur cloud
- Supabase Auth: daftar, masuk, dan keluar dengan email/kata sandi.
- Tabel `user_app_data`: menyimpan favorit, progres menu, target anggaran, stok bahan, daftar belanja, dan checklist dalam payload JSON.
- Row Level Security memastikan pengguna hanya dapat mengakses baris miliknya.
- Menu dan resep demo masih disediakan di dalam aplikasi; data resep dapat dipindahkan ke tabel khusus pada pengembangan lanjutan.

## Catatan keamanan
- Gunakan hanya Supabase publishable/anon key di frontend. Jangan pernah menaruh `service_role` key di aplikasi browser atau variabel `VITE_*`.
- Aktifkan email confirmation untuk penggunaan publik.
- Harga dan nilai nutrisi resep adalah estimasi, bukan hasil analisis laboratorium.
