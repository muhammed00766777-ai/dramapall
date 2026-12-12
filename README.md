# DramaPall (Static Site + Supabase)
1. supabase.com > New project. SQL Editor > supabase.sql içeriğini çalıştır.
2. Authentication > Providers > Email: "Confirm email" KAPALI olsun.
3. Authentication > Users > Add user: e-posta admin_76@dramapall.app, güçlü şifre, "Auto Confirm" açık. (Yönetici girişi: admin_76 + bu şifre)
4. config.js'i doldur (Project URL + publishable key + Cloudinary bilgileri).
5. GitHub'a yükle (dosyalar repo ana dizininde olsun).
6. Render > New > Static Site > repo seç. Build Command: boş. Publish Directory: .
