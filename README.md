# Harry Potter App - Responsi Mobile IF-F

## Login
- **Username**: bebas (minimal 5 karakter)
- **Password**: `123230031` (NIM)

## Fitur
1. **Login** - username bebas, password NIM, validasi min 5 karakter, session SharedPreferences
2. **Books View** - list buku dari API (cover, judul, tanggal rilis), tombol logout & profile di AppBar
3. **Book Detail** - semua properti buku
4. **Spells View** - list mantra, toggle favorit per-user, tombol logout di AppBar
5. **Favorite Spells** - list favorit, hapus + local notification
6. **Profile** - avatar huruf pertama username, username, kesan & pesan, tombol logout

## Setup
```bash
flutter pub get
flutter run
```

## Teknologi
- GetX, SharedPreferences, Hive, http, flutter_local_notifications
