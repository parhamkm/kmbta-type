<div align="center">

<img src="assets/demo.gif" alt="KMBTA Type Live Demo" width="100%" />

# KMBTA Type

**Type Persian or English on the wrong keyboard layout — fixed live, 100% locally.**

[![CI](https://github.com/denkikmbta/kmbta-type/actions/workflows/ci.yml/badge.svg)](https://github.com/denkikmbta/kmbta-type/actions/workflows/ci.yml)
[![macOS](https://img.shields.io/badge/macOS-13%2B-0A0A0C?style=flat-square&logo=apple&logoColor=white)](https://www.apple.com/macos/)
[![Swift](https://img.shields.io/badge/Swift-5.9%2B-F05138?style=flat-square&logo=swift&logoColor=white)](https://swift.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-3B82F6?style=flat-square)](LICENSE)
[![Zero Network](https://img.shields.io/badge/Privacy-100%25%20Offline-2EA44F?style=flat-square)](#features)

[Live Demo](https://denkikmbta.github.io/kmbta-type/) · [Features](#features) · [Shortcuts](#shortcuts) · [Build & Run](#build--run) · [Contributing](CONTRIBUTING.md) · [فارسی](README.fa.md)

</div>

---

## Why KMBTA Type?

Ever typed a full sentence on macOS only to look up and see:

```text
sghl oj,vd            →   سلام چطوری
ld;kdl                →   میکنیم
اثممخ صخقمی           →   hello world
```

**KMBTA Type** sits quietly in your menu bar, fixes mistyped words live on **`Space`**, automatically switches your macOS keyboard layout to **`Persian-ISIRI 2901`**, and preserves URLs, emails, `@handles`, numbers, and technical terms.

---

## Features

- **Live Auto-Convert on `Space`** — Uses a local dictionary + smart Persian-flow detection (handles 2-letter words like `تر`, `زد`, `دو`, mid-word punctuation like `میکنیم`, `چون`, `باگ`, and even `of → خب` mid-sentence).
- **Auto-Switch Keyboard Layout** — Once a Persian word is detected, seamlessly switches your macOS input source to `Persian-ISIRI 2901` so edits, backspaces, and follow-up typing feel 100% native.
- **Edit-After-Convert Mode** — Even with auto-switch disabled, backspacing into a just-converted word lets you fix single-character endings (`d → ی`, `i → ه`).
- **One-Key Convert & Undo** — Fix any selected text in place across any app (`Telegram`, `Notes`, `Chrome`, `VS Code`, `Slack`).
- **Zero Clipboard Clobbering** — Live replacements inject Unicode directly via `CGEvent`, and selection conversions restore your original clipboard.
- **100% Local & Private** — Zero network calls, zero telemetry, zero dependencies. Pure native Swift + SwiftUI.

## Shortcuts

| Shortcut | Action |
| :--- | :--- |
| **`Space`** | Live auto-convert the word you just typed |
| **`⌥⌘L`** | Convert selected text in place (auto-detects `EN → FA` or `FA → EN`) |
| **`⇧⇧`** *(Double-tap Right Shift)* | Same as `⌥⌘L` |
| **`⌥⌘Z`** | Undo the last live auto-convert |

## Build & Run

```bash
git clone https://github.com/denkikmbta/kmbta-type.git
cd kmbta-type
chmod +x build.sh
./build.sh
open "build/KMBTA Type.app"
```

### Accessibility Permission

For global live typing and hotkeys, enable **KMBTA Type** under:

```text
System Settings → Privacy & Security → Accessibility
```

> **Tip:** If you rebuild with an ad-hoc signature, macOS may require removing (`−`) and re-adding (`+`) `KMBTA Type.app` in Accessibility.

## Run Tests

```bash
swiftc -parse-as-library Sources/LayoutMapper.swift Sources/WordDict.swift Tests/test_mapper.swift -o /tmp/kmbta_type_test
/tmp/kmbta_type_test
```

## Architecture

```text
kmbta-type/
├── Sources/
│   ├── LayoutMapper.swift   # Bidirectional EN <-> FA key mapping + token protection
│   ├── WordDict.swift       # Local Persian dictionary, English whitelist & flow overrides
│   └── main.swift           # Native SwiftUI menu bar UI, CGEventTap & TIS layout switcher
├── Tests/
│   └── test_mapper.swift    # Unit tests for mapping & token preservation
└── build.sh                 # Zero-dependency macOS .app bundle builder
```

---

## معرفی فارسی

**KMBTA Type** یک ابزار سبک، سریع و **متن‌باز برای macOS** است که وقتی با چیدمان کیبورد اشتباه تایپ می‌کنی (مثلاً `sghl oj,vd` به‌جای `سلام چطوری` یا `اثممخ صخقمی` به‌جای `hello world`)، کلمه را در لحظه روی **`Space`** اصلاح می‌کند و در صورت نیاز کیبورد سیستم را هم خودکار روی **`Persian-ISIRI 2901`** می‌برد تا ادامه‌ی تایپ و ویرایش کاملاً نیتیو باشد.

- کاملاً **آفلاین و خصوصی** (صفر درخواست شبکه، صفر وابستگی خارجی)
- محافظت خودکار از لینک‌ها، ایمیل‌ها، `@handle` و اعداد
- پشتیبانی از **`⌥⌘L`** (تبدیل متن انتخاب‌شده)، **`⇧⇧`** (دبل‌تپ Shift راست) و **`⌥⌘Z`** (بازگردانی آخرین تبدیل)

## Acknowledgments

Inspired by [Diyar](https://diyar.digital/fa/), a Persian/English keyboard layout utility on Windows. **KMBTA Type** is an independent, native, open-source macOS implementation.

## Contributing

Contributions are welcome — see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines on suggesting words, improving mappings, or submitting pull requests.

## License

MIT — see [LICENSE](LICENSE).
