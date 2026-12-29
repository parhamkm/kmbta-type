<div dir="rtl" align="right">

<p align="center">
  <img src="assets/banner.jpg" alt="KMBTA Type" width="100%" />
</p>

<h1 align="center">KMBTA Type</h1>

<p align="center">
  ابزار بومی و متن‌باز macOS برای اصلاح خودکار اشتباه چیدمان کیبورد فارسی و انگلیسی، کاملاً محلی و آفلاین.
</p>

<p align="center">
  <a href="https://denkikmbta.github.io/kmbta-type/">دموی زنده</a> · <a href="README.md">English</a> · <a href="#ویژگی‌ها">ویژگی‌ها</a> · <a href="#میانبرها">میانبرها</a> · <a href="CONTRIBUTING.md">مشارکت</a>
</p>

---

## معرفی

`KMBTA Type` یک اپلیکیشن سبک در منوبار macOS است که هنگام تایپ با چیدمان اشتباه کیبورد، کلمات را به‌صورت زنده و روی کلید `Space` اصلاح می‌کند و بدون هیچ‌گونه ارتباط شبکه‌ای اجرا می‌شود.

```text
sghl oj,vd    →    سلام چطوری
ld;kdl        →    میکنیم
اثممخ صخقمی   →    hello world
```

## ویژگی‌ها

- **تبدیل خودکار روی `Space`:** با استفاده از دیکشنری محلی فارسی، لیست سفید اصطلاحات انگلیسی و تشخیص جریان تایپ فارسی.
- **تغییر خودکار چیدمان کیبورد:** پس از تشخیص اولین کلمه فارسی، ورودی macOS را به `Persian-ISIRI 2901` منتقل می‌کند تا ویرایش و ادامه تایپ به‌صورت بومی انجام شود.
- **حالت ویرایش پس از تبدیل:** حتی با خاموش بودن تغییر خودکار چیدمان، هنگام پاک‌کردن و اصلاح انتهای کلمه تبدیل‌شده، پسوندهای تک‌حرفی نیز صحیح تبدیل می‌شوند.
- **محافظت از توکن‌های غیرمتنی:** لینک‌ها، ایمیل‌ها، `@handle` و اعداد بدون تغییر باقی می‌مانند.
- **بدون تغییر کلیپ‌بورد در تایپ زنده:** جایگزینی متن از طریق `CGEvent` انجام می‌شود و هنگام تبدیل متن انتخاب‌شده نیز محتوای قبلی کلیپ‌بورد بازگردانده می‌شود.
- **حریم خصوصی کامل:** بدون درخواست شبکه، بدون تله‌متری و بدون وابستگی خارجی.

## میانبرها

| میانبر | عملکرد |
| :--- | :--- |
| `Space` | تبدیل خودکار کلمه تایپ‌شده |
| `⌥⌘L` | تبدیل متن انتخاب‌شده (تشخیص خودکار جهت `EN → FA` یا `FA → EN`) |
| `⇧⇧` (دبل‌تپ Shift راست) | تبدیل متن انتخاب‌شده |
| `⌥⌘Z` | بازگردانی آخرین تبدیل خودکار |

## ساخت و اجرا

```bash
git clone https://github.com/denkikmbta/kmbta-type.git
cd kmbta-type
chmod +x build.sh
./build.sh
open "build/KMBTA Type.app"
```

### مجوز دسترسی (Accessibility)

برای شنود سراسری کلیدها و جایگزینی زنده متن، دسترسی `KMBTA Type` را در مسیر زیر فعال کنید:

```text
System Settings → Privacy & Security → Accessibility
```

> پس از بازسازی برنامه با امضای ad-hoc، ممکن است لازم باشد برنامه را یک بار از فهرست Accessibility حذف و دوباره اضافه کنید.

## اجرای تست‌ها

```bash
swiftc -parse-as-library Sources/LayoutMapper.swift Sources/WordDict.swift Tests/test_mapper.swift -o /tmp/kmbta_type_test
/tmp/kmbta_type_test
```

## ساختار پروژه

```text
kmbta-type/
├── assets/
│   └── banner.jpg
├── Sources/
│   ├── LayoutMapper.swift   # نگاشت دوطرفه EN <-> FA و محافظت از توکن‌ها
│   ├── WordDict.swift       # دیکشنری محلی فارسی و لیست سفید انگلیسی
│   └── main.swift           # رابط کاربری SwiftUI، CGEventTap و مدیریت چیدمان
├── Tests/
│   └── test_mapper.swift    # تست‌های واحد
└── build.sh                 # اسکریپت ساخت بسته macOS .app
```

## الهام‌بخش

ایده اولیه این پروژه از ابزار [دیار (Diyar)](https://diyar.digital/fa/) روی ویندوز الهام گرفته شده است. `KMBTA Type` یک پیاده‌سازی مستقل، بومی و متن‌باز برای macOS است.

## مجوز

این پروژه تحت مجوز [MIT](LICENSE) منتشر شده است.

</div>
