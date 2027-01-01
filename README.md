# خلیج فارس

وب‌سایت راهنمای اعتبارسنجی بانکی، فارسی و سازگار با موبایل.

## صفحات
- `index.html`: صفحه عمومی راهنما و لینک‌های ارائه‌دهندگان خدمت
- `admin.html`: پنل مدیریت درخواست‌ها با Firebase Authentication و Cloud Firestore
- `firestore.rules`: قوانین امنیتی دیتابیس؛ فقط شناسه مدیر تعیین‌شده دسترسی دارد

## راه‌اندازی Firebase
1. در https://console.firebase.google.com یک پروژه بسازید.
2. در Project settings، بخش Your apps، یک برنامه Web ثبت کنید و مقادیر `apiKey`، `authDomain`، `projectId` و `appId` را بردارید.
3. از بخش Authentication، روش Email/Password را فعال و حساب مدیر را ایجاد کنید.
4. شناسه UID حساب مدیر را از بخش Users بردارید.
5. در فایل `admin.html` مقادیر `PASTE_FIREBASE_WEB_API_KEY`، `PASTE_PROJECT_ID`، `PASTE_FIREBASE_APP_ID` و `PASTE_ADMIN_USER_UID` را جایگزین کنید.
6. در Cloud Firestore یک دیتابیس بسازید. از بخش Rules، محتوای فایل `firestore.rules` را جای‌گذاری کنید و در آن نیز `PASTE_ADMIN_USER_UID` را با همان UID جایگزین کنید.
7. سایت GitHub Pages را دوباره باز کنید و با حساب مدیر وارد شوید.

## امنیت
- هیچ رمز عبور یا کلید service account را در کد قرار ندهید.
- تنظیمات Firebase Web App عمومی هستند؛ دسترسی داده‌ها باید با Authentication و Firestore Security Rules محدود شود.
- قوانین فعلی فقط به UID مدیر مشخص‌شده اجازه خواندن، ساختن، ویرایش و حذف اسناد مجموعه requests را می‌دهد.
- سایت فعلاً سرویس راهنمای اعتبارسنجی است و به بانک یا پایگاه رسمی اعتبارسنجی اتصال مستقیم ندارد.
