# کرسیِ یلدا — ویژه کانال تلگرام @otaqe_pni 🍉🕯️

وب‌اپلیکیشن تعاملی، سه‌بعدی و انیمیشنی شب یلدا برای کانال تلگرام [@otaqe_pni](https://t.me/otaqe_pni)، آماده انتشار مستقیم و رایگان روی **GitHub Pages** با قابلیت اتصال به دیتابیس رایگان **Supabase**.

## ساختار پروژه
- `index.html` — فایل اصلی وب‌اپلیکیشن (بدون نیاز به Build یا Node.js)
- `assets/music.mp3` — آهنگ «شب طولانی (آخ تو شب یلدای منی)» علی مولایی (کیفیت اصلی 320kbps)
- `assets/miguel_phonk.m4a` — آهنگ «Miguel Phonk (Violin) — Aaron Rivera»
- `assets/sfx/` — افکت‌های صوتی تعاملی دکمه‌ها، تب‌ها، شاتر کارت‌پستال و هدایا
- `assets/korsi.jpg` / `assets/hafez.jpg` / `assets/logo.jpg` — تصاویر اختصاصی کرسی، حافظ و لوگوی اتاق پنی
- `supabase_setup.sql` — اسکریپت ساخت جدول هدایا و سیاست‌های امنیتی RLS در Supabase
- `.github/workflows/deploy.yml` — ورک‌فلو انتشار خودکار روی GitHub Pages
- `.nojekyll` — جلوگیری از پردازش اضافه Jekyll در گیت‌هاب پیجز

## اتصال دیتابیس آنلاین هدایا (اختیاری و رایگان)
1. در [Supabase](https://supabase.com) یک پروژه رایگان بسازید.
2. محتوای `supabase_setup.sql` را در بخش **SQL Editor** اجرا کنید.
3. مقادیر **Project URL** و **anon public key** را از `Project Settings > API` کپی کنید و در `index.html` (مقادیر `SUPABASE_URL` و `SUPABASE_ANON_KEY`) قرار دهید.
