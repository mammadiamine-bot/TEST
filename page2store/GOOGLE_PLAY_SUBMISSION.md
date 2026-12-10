# Page2Store — Google Play submission pack

Live web app: https://sociable-smart-assist-go.base44.app
Package: `com.page2store.app` (from `/.well-known/assetlinks.json`, verified live)
Developer: Barmajli

## 1. Store listing

**App name (30):** Page2Store – متجرك من صفحتك
**Short description AR (80):** حوّل صفحتك على فيسبوك وإنستغرام إلى متجر إلكتروني احترافي بالذكاء الاصطناعي
**Short description EN (80):** Turn your Facebook or Instagram page into a smart online store with AI

**Full description AR:**
Page2Store من برمجلي يحوّل صفحتك على فيسبوك أو إنستغرام إلى متجر إلكتروني حقيقي جاهز للبيع خلال دقائق.

• استيراد تلقائي: اربط صفحتك ونستورد منشوراتك ونستخرج منها المنتجات والصور والأسعار.
• مراجعة ذكية: تقبل أو ترفض كل منتج قبل نشره، ولا يُنشر شيء دون موافقتك.
• تصميم احترافي: اختر تصميم متجرك وألوانه بضغطة واحدة.
• نشر فوري: رابط متجر جاهز للمشاركة مع عملائك.
• الطلبات والتحليلات: تابع الطلبات والزيارات ونقرات واتساب من مكان واحد.
• واتساب بالذكاء الاصطناعي: مساعد يرد على عملائك ويحوّل المحادثات إلى طلبات (حسب الباقة).
• حملات إعلانية: أنشئ تصاميم إعلانية لمنتجاتك بسهولة.

يدعم العربية والإنجليزية والفرنسية، والوضع الفاتح والداكن.
تستطيع حذف حسابك وكل بياناتك في أي وقت من داخل التطبيق.

**Full description EN:**
Page2Store by Barmajli turns your Facebook or Instagram page into a real online store, ready to sell in minutes.

• Automatic import: connect your page and we extract products, photos and prices from your posts.
• Smart review: accept or reject every product before it goes live. Nothing is published without your approval.
• Professional design: pick your store design and colors in one tap.
• Instant publishing: get a shareable store link for your customers.
• Orders and analytics: track orders, visits and WhatsApp clicks in one place.
• WhatsApp AI: an assistant that answers customers and turns chats into orders (plan-dependent).
• Ad studio: create ad creatives for your products.

Arabic, English and French. Light and dark mode.
You can delete your account and all data at any time inside the app.

**Category:** Business · **Tags:** Store builder, E-commerce, Small business
**Privacy policy URL:** https://sociable-smart-assist-go.base44.app/privacy
**Terms:** https://sociable-smart-assist-go.base44.app/terms
**Website:** https://sociable-smart-assist-go.base44.app
**Contact email:** _(your support email)_

## 2. App content (Policy)

- **Ads:** No, the app contains no ads.
- **App access:** Restricted. Provide a reviewer test account (email + password) whose store already has imported products, and explain in the notes that Facebook/Instagram connection is optional for review.
- **Target audience:** 18+ (business owners). Not designed for children.
- **Content rating (IARC questionnaire):** Category "Utility, Productivity, Communication or Other". No violence, sexual content, profanity, drugs or gambling. Users can interact/exchange content: **Yes** (store owners and customers chat over WhatsApp, and storefronts are public). Shares location: No. Digital purchases: **Yes** only if Play Billing subscriptions are enabled; otherwise No. → Expected rating: Everyone / PEGI 3.
- **News app:** No. **Government app:** No. **Financial features:** None. **Health:** None.
- **Account deletion:** Supported in-app (Profile → Delete account). Web URL for the deletion form: https://sociable-smart-assist-go.base44.app/privacy (the deletion section is live; verified).

## 3. Data safety form

Encrypted in transit: **Yes**. Users can request deletion: **Yes**. Data shared with third parties: **No** (processors only: Base44 hosting, Meta for connected accounts, AI processing).

| Data type | Collected | Purpose | Optional? |
|---|---|---|---|
| Name | Yes | Account management | Required |
| Email address | Yes | Account management, communications | Required |
| Phone number (merchant WhatsApp) | Yes | App functionality | Optional |
| User IDs | Yes | Account management | Required |
| Photos (product images from the user's page and uploads) | Yes | App functionality | Required for the store |
| Other user-generated content (posts, product text) | Yes | App functionality | Required |
| Messages (WhatsApp customer chats, if WhatsApp AI is enabled) | Yes | App functionality | Optional |
| Purchase history (store orders) | Yes | App functionality, analytics | Required |
| App interactions (store visits, clicks) | Yes | Analytics | Required |
| Crash logs / diagnostics | No | — | — |
| Location, contacts, calendar, health, financial info | No | — | — |

## 4. Release notes (v1.0.x)

AR: إطلاق Page2Store: حوّل صفحتك إلى متجر ذكي. واجهة أسرع وأخف، لوحة تحكم أبسط، وإصلاح الضغطات غير المقصودة أثناء التمرير.
EN: Launch of Page2Store: turn your page into a smart store. Faster, lighter UI, a simpler dashboard, and no more accidental taps while scrolling.

## 5. Notes for the reviewer

Page2Store lets business owners build an online store from the content of their own Facebook/Instagram page. Sign in with the test account provided; it already has an imported store, so every feature can be reviewed without connecting a social account. Connecting Facebook/Instagram uses Meta's official OAuth in the external browser. WhatsApp AI is optional and requires the merchant's own WhatsApp Business account. Account deletion: Profile → Delete account.

## 6. Graphic assets checklist

- App icon 512×512 PNG (the current 1024 icon: https://media.base44.com/images/public/6a81a6a9a77f478dd0f33ac1/7a8cc2d1d_2.png, resized)
- Feature graphic 1024×500
- At least 2 phone screenshots (1080×1920 or larger): Home, Dashboard, Review, Storefront

## 7. Steps that need your Google account (I can't do these from here)

1. Play Console → Create app → package `com.page2store.app`.
2. Paste sections 1–3 above.
3. Build a signed **AAB** in the native project (`D:\Software projects\B4\Page2Store-AI-Native`) using the same signing key whose SHA-256 is in `assetlinks.json` (`B4:9A:04:5F:…:05:40`). If Play App Signing generates a new key, add its SHA-256 to `assetlinks.json` too, otherwise App Links will break.
4. Testing → Internal testing → upload the AAB → add yourself as a tester → install from Play and test.
5. New personal developer accounts: Google requires a **closed test with 12 testers for 14 days** before Production is unlocked.
6. Production → Create release → submit for review.
