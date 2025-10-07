# User Management System - Cloud Developer Practical Exam

## Overview

Aplikasi manajemen pengguna sederhana yang terhubung dengan PostgreSQL di Supabase, dengan fitur upload file dan persistent storage.

## Features

- ✅ Form input data pengguna (nama dan email)
- ✅ Upload foto profil pengguna
- ✅ Simpan dan tampilkan data dari database PostgreSQL
- ✅ Menggunakan environment variables untuk koneksi database
- ✅ Persistent storage untuk file upload

## Tech Stack

- **Framework**: Next.js 15.5.4 (App Router)
- **Database**: PostgreSQL (Supabase)
- **Storage**: Supabase Storage
- **Styling**: Tailwind CSS
- **Language**: TypeScript

## Prerequisites

1. Node.js (v18 atau lebih baru)
2. Akun Supabase (sudah dibuat)
3. PostgreSQL database di Supabase

## Database Setup

### 1. Buat Tabel Users di Supabase

Jalankan SQL berikut di Supabase SQL Editor:

```sql
CREATE TABLE users (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  profile_photo TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);
```

### 2. Buat Storage Bucket untuk Upload File

**PENTING:** Ikuti langkah ini dengan seksama untuk menghindari error 500 saat upload!

#### Langkah-langkah:

1. Buka Supabase Dashboard → **Storage**
2. Klik **"New bucket"**
3. Isi form:
   - **Name**: `profiles`
   - **Public bucket**: ✅ **Centang/Enable** (WAJIB!)
   - **File size limit**: 5 MB (opsional)
   - **Allowed MIME types**: `image/*` (opsional, untuk keamanan)
4. Klik **"Create bucket"**

#### Verifikasi Bucket:

1. Pastikan bucket `profiles` muncul di daftar
2. Pastikan ada badge **"Public"** di samping nama bucket
3. Jika belum public, klik bucket → Settings → centang "Public bucket"

### 3. Setup Storage Policies (SANGAT PENTING!)

**WAJIB:** Tanpa langkah ini, upload akan gagal dengan error "row violates row-level security policy"

#### Cara Setup Policies:

1. Buka Supabase Dashboard → **SQL Editor**
2. Klik **"New query"**
3. Copy & Paste SQL dari file `storage-policies.sql` atau langsung paste ini:

```sql
-- Enable RLS
ALTER TABLE storage.objects ENABLE ROW LEVEL SECURITY;

-- Allow public uploads
CREATE POLICY "Allow public uploads to profiles bucket"
ON storage.objects FOR INSERT
TO public
WITH CHECK (bucket_id = 'profiles');

-- Allow public reads
CREATE POLICY "Allow public reads from profiles bucket"
ON storage.objects FOR SELECT
TO public
USING (bucket_id = 'profiles');

-- Allow public updates
CREATE POLICY "Allow public updates to profiles bucket"
ON storage.objects FOR UPDATE
TO public
USING (bucket_id = 'profiles')
WITH CHECK (bucket_id = 'profiles');

-- Allow public deletes
CREATE POLICY "Allow public deletes from profiles bucket"
ON storage.objects FOR DELETE
TO public
USING (bucket_id = 'profiles');
```

4. Klik **"Run"** atau tekan `Ctrl + Enter`
5. Tunggu hingga muncul pesan "Success"

#### Verifikasi Policies:

1. Buka **Storage** → Klik bucket `profiles` → Tab **Policies**
2. Anda harus melihat 4 policies:
   - ✅ "Allow public uploads to profiles bucket"
   - ✅ "Allow public reads from profiles bucket"
   - ✅ "Allow public updates to profiles bucket"
   - ✅ "Allow public deletes from profiles bucket"
3. Pastikan semua policies dalam status **enabled** (hijau)

#### Troubleshooting:

Jika upload masih error:

1. ✅ Bucket `profiles` sudah dibuat dan **Public**
2. ✅ Policies sudah di-run di SQL Editor
3. ✅ Semua 4 policies muncul di tab Policies
4. ✅ Environment variables di `.env.local` benar
5. 🔄 Restart development server (`Ctrl+C` lalu `npm run dev`)

## Installation

### 1. Clone dan Install Dependencies

```bash
npm install
```

### 2. Konfigurasi Environment Variables

Buat file `.env.local` dan isi dengan:

```env
NEXT_PUBLIC_SUPABASE_URL=https://your-project.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-key
STORAGE_PATH=/uploads
```

**Cara mendapatkan credentials:**

1. Buka Supabase Dashboard
2. Pilih project Anda
3. Settings → API
4. Copy `Project URL` dan `anon/public key`

### 3. Jalankan Development Server

```bash
npm run dev
```

Buka [http://localhost:3000](http://localhost:3000) di browser.

## Application Structure

```
src/
├── app/
│   ├── api/
│   │   ├── users/
│   │   │   └── route.ts      # API endpoint untuk CRUD users
│   │   └── upload/
│   │       └── route.ts      # API endpoint untuk upload file
│   ├── page.tsx              # Halaman utama
│   └── layout.tsx
├── components/
│   ├── UserForm.tsx          # Form input user
│   └── UserList.tsx          # Daftar users
├── lib/
│   └── supabase.ts           # Supabase client configuration
└── types/
    └── database.ts           # TypeScript types
```

## Usage

### Menambah User Baru

1. Isi form dengan nama dan email
2. (Opsional) Upload foto profil
3. Klik tombol "Add User"
4. Data akan tersimpan di database dan file di storage

### Melihat Daftar User

- Daftar user akan otomatis ditampilkan di sisi kanan
- Termasuk foto profil, nama, email, dan tanggal dibuat

## API Endpoints

### GET /api/users

Mengambil semua data users dari database.

**Response:**

```json
{
  "success": true,
  "data": [
    {
      "id": "uuid",
      "name": "John Doe",
      "email": "john@example.com",
      "profile_photo": "url",
      "created_at": "timestamp"
    }
  ]
}
```

### POST /api/users

Menyimpan user baru ke database.

**Request Body:**

```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "profile_photo": "url"
}
```

### POST /api/upload

Upload file foto profil.

**Request:** FormData dengan field `file`

**Response:**

```json
{
  "success": true,
  "url": "https://..."
}
```

## Deployment

### Deploy ke Vercel

```bash
npm run build
```

Atau push ke GitHub dan connect dengan Vercel:

1. Import project di Vercel
2. Set environment variables
3. Deploy

### Environment Variables di Production

Pastikan set variabel berikut di platform deployment:

- `NEXT_PUBLIC_SUPABASE_URL`
- `NEXT_PUBLIC_SUPABASE_ANON_KEY`
- `STORAGE_PATH`

## Testing

### Test Koneksi Database

1. Buka aplikasi di browser
2. Isi form dan submit
3. Jika berhasil, data akan muncul di daftar user
4. Cek Supabase Dashboard untuk verifikasi data tersimpan

### Test File Upload

1. Pilih file gambar di form
2. Submit form
3. Foto akan muncul di daftar user
4. Cek Supabase Storage bucket `profiles`

## Troubleshooting

### Error: "Failed to fetch"

- Pastikan environment variables sudah benar
- Cek koneksi internet
- Verifikasi Supabase project masih aktif

### Error: "Storage bucket not found"

- Pastikan bucket `profiles` sudah dibuat di Supabase
- Set bucket policy sebagai public

### Error: "Invalid API key"

- Regenerate API key di Supabase Dashboard
- Update `.env.local` dengan key baru

## License

MIT

---

**Dibuat untuk Ujian Praktik Cloud Developer**
Waktu Pengerjaan: 3 Jam
