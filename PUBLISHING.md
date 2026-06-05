# 📤 Railway'da publish qilib pul ishlash — qadam-baqadam

Bu repo n8n servisini belgilaydi. Postgres + volume + o'zgaruvchilarni Railway
template muharririda ulaymiz. Quyidagi qadamlarni bajaring.

## 1. Repo'ni GitHub'ga joylash

```bash
cd railway-templates/n8n-production
git init
git add .
git commit -m "n8n production Railway template"
gh repo create n8n-railway-template --public --source=. --push
# yoki GitHub'da qo'lda repo ochib, remote qo'shing
```

## 2. Railway'da loyiha yaratish (template'ning "manbasi")

1. https://railway.com → **New Project** → **Deploy from GitHub repo** → shu repo.
2. Loyihaga **Postgres** qo'shing: **New** → **Database** → **Add PostgreSQL**.
3. n8n servisiga **Volume** ulang: n8n servis → **Settings** → **Volumes** →
   mount path: `/home/node/.n8n`.
4. n8n servis → **Variables** → `.env.example`dagi barcha o'zgaruvchilarni qo'shing.
   - `${{Postgres.PGHOST}}` kabi reference'lar Postgres servisingiz nomiga mos kelsin.
   - `N8N_ENCRYPTION_KEY` va parollarni Railway **Generate** tugmasi bilan yarating.
5. Deploy bo'lib, domen ochilib, n8n ishlayotganini tekshiring (login qiling).

> **Muhim:** Template sotishdan oldin O'ZINGIZ deploy qilib, hammasi ishlashiga
> ishonch hosil qiling. Ishlamaydigan template = yomon reyting = kam daromad.

## 3. Template sifatida publish qilish

1. Ishlаётган loyihangizda yuqori o'ng burchak → **⋯** → **Create Template**
   (yoki https://railway.com/account/templates → **New Template**).
2. To'ldiring:
   - **Nomi:** masalan `n8n — Production (Postgres)`
   - **Tavsif:** qisqa, foyda haqida ("Self-hosted workflow automation with
     persistent Postgres, HTTPS, and basic auth").
   - **Icon / cover:** n8n logosi — chiroyli ko'rinish ko'p deploy keltiradi.
   - **Tags:** automation, workflow, no-code, self-hosted.
3. Servislar, o'zgaruvchilar va volume to'g'ri ko'chganini tekshiring.
4. **Publish to Marketplace** — bu majburiy, aks holda kickback olmaysiz.

## 4. Kickback (pul) yoqish

1. https://railway.com/account → **Earnings** (yoki Workspace settings → Earnings).
2. Kickback'ni yoqing.
3. Naqd pul uchun **Stripe Connect** ulang (Credits avtomatik, naqd uchun Stripe).
4. Stavka: usage'ning **15%** + qo'llab-quvvatlasangiz **+10% = 25%**.

## 5. Daromadni oshirish

- **Template Queue'da savollarga javob bering** → +10% qo'shimcha.
- **Bir nechta sifatli template** chiqaring (n8n, Ghost, NocoDB, Uptime Kuma...).
- README'da **Deploy tugmasi** bo'lsin va uni Twitter/X, Reddit (r/selfhosted,
  r/n8n), dev hamjamiyatlarda ulashing → ko'proq deploy.
- **Always-on, resurs sarflaydigan** template'larga e'tibor bering — kickback
  usage'dan hisoblanadi.
- Versiyalarni **yangilab turing** — eskirgan template'lar deploy bo'lmaydi.

## 6. Real raqamlar

- Railway developerlarga template'lar uchun jami **~$1M** to'lagan.
- Daromad to'g'ridan-to'g'ri foydalanuvchilar sonifga va ular sarflagan
  resursga bog'liq. 10-20 ta faol foydalanuvchi muntazam daromad beradi.

Manbalar:
- Kickback dasturi: https://railway.com/open-source-kickback
- Docs: https://docs.railway.com/templates/kickbacks
