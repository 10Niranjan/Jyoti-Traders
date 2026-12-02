# Play Console — what to paste where

Everything below is written from the app's actual code and the live privacy policy.
Fill the sections in Play Console → **Grow → Store presence** and **Policy → App content**.

---

## ⚠️ Fix before submitting: two categories break Play policy

Google Play's *Inappropriate Content → Dangerous products* policy (checked 2026-11-27) says:

> "We don't allow apps that facilitate the sale of explosives, firearms, ammunition…"
> "We don't allow apps that facilitate the sale of tobacco or products containing nicotine…"

- **Firecrackers** (sparklers, anar, chakra, rockets) are explosives. Google's own shopping policy lists
  "firecrackers" by name as explosives. Leaving this category in the app risks rejection or removal.
  **Action:** in the live app, Admin → Catalog → Categories → turn **Firecrackers** off (inactive) before
  review. In builds from 27 Nov 2026 on, turning a category off also hides its
  products from search, wishlist and Buy Again (before, only the category tile disappeared). The client can still sell them by phone/in the shop, just not through the app.
  (Diya sets are not explosives — move them to "Other Grocery" if the client wants to keep them.)
- **Paan Patti Sahitya** — the current items (supari, kattha, gulkand, saunf, elaichi) are fine.
  **Tell the client: never add tobacco, gutkha, khaini, cigarettes or anything with nicotine.**

---

## 1. Store listing (Grow → Store presence → Main store listing)

**App name** (max 30): `Jyoti Kirana Store`

**Short description** (max 80):

```
Order wholesale groceries from Jyoti Kirana Store. For registered retailers.
```

**Full description** (max 4000):

```
Jyoti Kirana Store is the ordering app for retailers who buy from Jyoti Kirana Store, Pune. Browse the full catalogue, place orders any time, and track every delivery — no phone calls or handwritten lists.

FOR REGISTERED RETAILERS
Sign up with your shop details. The store owner checks and approves every account before you can order, so only genuine retailers can buy at wholesale rates.

WHAT YOU CAN DO
• Browse groceries by category — rice, grains, pulses, oil, tea, soaps, shampoos, hardware and more
• Search any product and sort results by price
• Better rates on bigger quantities — products sold by weight get cheaper per kg as you buy more, and you see the rate before you add to cart
• Buy any weight you need — pick a quick size or type your own
• Save products to your wishlist and re-order past orders in one tap
• Minimum order ₹2,500
• Delivery charge worked out from your distance to the warehouse, shown before you place the order
• Pay by Cash on Delivery or UPI
• Track every order: Placed → Confirmed → Out for Delivery → Delivered
• Cancel within 10 minutes of ordering if you made a mistake
• Download or share a PDF invoice for any order
• Get notified about order updates, low stock on items you buy often, and offers
• Use the app in English, हिंदी or मराठी, in light or dark mode

SUPPORT
Call or WhatsApp +91 98604 60325, or email vishvatejkatkar007@gmail.com.
```

**App icon** 512×512 — interim: `play_store/icon_512.png` (storefront mark on saffron, same as the launcher icon).
**Feature graphic** 1024×500 — interim: `play_store/feature_graphic_1024x500.png`.
Both come from `tool/brand/make_icons.py`; swap them (and the launcher icon) when the client's logo arrives.
**Phone screenshots** — 8 ready in `play_store/screenshots/` (1080×2160, demo data, Firecrackers hidden).
Upload in file-name order. Replace once the real catalogue and logo are in.

## 2. Store settings (Grow → Store presence → Store settings)

| Field | Value |
|---|---|
| App or game | App |
| Category | **Shopping** |
| Tags | Shopping, Groceries (pick from Play's list) |
| Email | vishvatejkatkar007@gmail.com |
| Phone | +91 9860460325 |
| Website | leave blank (or the privacy-policy URL) |

---

## 3. App content (Policy → App content)

### Privacy policy
`https://jyoti-traders-app.web.app/privacy-policy`

### App access → **All or some functionality is restricted**
Reviewers can't see anything without an approved account. Add one instruction:

- **Name:** Reviewer retailer account
- **Username:** `niranjanpatil1683+playreview@gmail.com` (shop "Google Play Review", created 27 Nov 2026
  in the live app). **Password:** given to the developer separately — not stored in this repo.
  Approve it in Admin → Retailers → Pending before submitting. Never delete it with the QA test data.
- **Instructions:** "Sign in with these details. The account is already approved, so you land on the
  catalogue. New sign-ups wait for the store owner's approval."

### Ads → **No, my app does not contain ads**

### Advertising ID → **No** (the AD_ID permission is removed from the build, commit `ce8bd45`)

### Content rating (IARC questionnaire)
- Category: **All other app types**
- Violence, fear, sexual content, gambling, bad language: **No** to all
- Online content (product listings loaded from the server): **Yes**
- Controlled substances (alcohol, tobacco, drugs): **No** — true only while no tobacco is listed
- Users can interact or exchange content with each other: **No**
- Shares the user's location with other users: **No**
- Lets users buy digital goods: **No** (physical goods only)
- Expected result: rated for everyone (3+)

### Target audience → **18 and over** only. Appeals to children: **No**.

### News app → No. Government app → No. Health app → No.
### Financial features → **My app doesn't provide any financial features** (UPI is paid in the user's own UPI app; nothing is processed in-app).

### Data safety

**Overview answers**
| Question | Answer |
|---|---|
| Does your app collect or share any required user data types? | **Yes** |
| Is all user data encrypted in transit? | **Yes** (HTTPS) |
| Which ways can users request data deletion? | Account creation: **Username and password**. Delete-account link: `https://jyoti-traders-app.web.app/privacy-policy#delete-account`. In-app: **Yes** (Profile → Settings → Delete account) |

**Shared:** tick **nothing as shared**. Firebase and Cloudinary process data *for* the store
(service providers), which Play does not count as sharing. The store owner is the developer, not a third party.

**Collected** — for every row: *Collected = Yes, Shared = No, Processed ephemerally = No*.

| Data type | Required / optional | Purposes |
|---|---|---|
| Location → Approximate location | Optional | App functionality |
| Location → Precise location | Optional | App functionality |
| Personal info → Name | Required | App functionality, Account management |
| Personal info → Email address | Required | App functionality, Account management |
| Personal info → User IDs | Required | App functionality, Account management |
| Personal info → Address | Required | App functionality |
| Personal info → Phone number | Required | App functionality, Account management |
| Personal info → Other info (shop name, GST number, business hours) | Required | App functionality, Account management |
| Financial info → User payment info (bank account, IFSC, UPI ID for refunds) | Optional | App functionality |
| Financial info → Purchase history | Required | App functionality, Analytics |
| Photos and videos → Photos | Optional | App functionality |
| App activity → App interactions | Required | Analytics |
| App info and performance → Crash logs | Required | Analytics |
| App info and performance → Diagnostics | Required | Analytics |
| Device or other IDs | Required | App functionality, Analytics, Fraud prevention, security, and compliance |

Not collected (leave unticked): contacts, messages, calendar, files/docs, audio, health, web history,
in-app search history (recent searches stay on the phone only), installed apps.

Sources: sign-up fields (`auth_screen.dart`: name, phone, shop name, email, password), profile
(address + GPS on tap, GST, business hours, payout), image uploads to Cloudinary, orders in Firestore,
FCM token, Firebase Analytics (login, sign-up, purchase events), Crashlytics, App Check.
