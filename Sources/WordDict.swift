import Foundation

/// Lightweight local dictionary for smart word-boundary EN->FA auto-conversion.
/// Zero network calls, O(1) lookups.
enum WordDict {
    static let englishWhitelist: Set<String> = [
        "a", "i", "an", "am", "is", "are", "was", "were", "be", "been", "do", "does", "did",
        "no", "not", "yes", "ok", "okay", "hi", "hey", "hello", "bye", "thanks", "thank", "please",
        "the", "and", "or", "but", "if", "so", "to", "of", "in", "on", "at", "by", "for", "with",
        "from", "as", "it", "its", "this", "that", "these", "those", "my", "your", "his", "her",
        "our", "their", "we", "you", "he", "she", "they", "me", "him", "us", "them",
        "can", "will", "would", "could", "should", "have", "has", "had", "get", "got", "go", "went",
        "make", "made", "take", "see", "saw", "know", "new", "old", "good", "bad", "big", "small",
        "all", "any", "some", "one", "two", "three", "four", "five", "now", "then", "here", "there",
        "when", "where", "why", "how", "what", "who", "up", "down", "out", "off", "over", "back",
        "just", "only", "also", "very", "more", "most", "less", "much", "many", "time", "day", "night",
        "work", "home", "gym", "car", "app", "web", "mac", "ios", "dev", "api", "url", "cli", "ssh",
        "git", "github", "bug", "fix", "ui", "ux", "log", "logs", "run", "test", "tests", "build",
        "code", "data", "file", "files", "json", "http", "https", "html", "css", "js", "ts", "sql",
        "png", "jpg", "jpeg", "mp3", "m4a", "mp4", "pdf", "zip", "bot", "hub", "sync", "send",
        "copy", "paste", "open", "close", "save", "done", "next", "prev", "play", "pause", "stop",
        "skip", "mute", "lock", "wifi", "bt", "gps", "map", "note", "notes", "chat", "list", "view",
        "edit", "add", "del", "delete", "clean", "fast", "slow", "dark", "light", "mode", "pro",
        "max", "min", "top", "end", "start", "help", "info", "news", "task", "plan", "idea", "ram",
        "cpu", "gpu", "ssd", "usb", "led", "esp", "iot", "rf", "nc", "anc", "eq", "hz", "db", "kb",
        "mb", "gb", "ms", "fps", "km", "kmh", "min", "sec", "hr", "pm", "am", "id", "ip", "dns",
        "vpn", "tls", "ssl", "jwt", "otp", "pin", "key", "pwd", "env", "var", "let", "def", "func",
        "true", "false", "null", "none", "void", "self", "main", "init", "push", "pull", "diff",
        "commit", "branch", "merge", "clone", "fork", "repo", "docker", "nginx", "linux", "macos",
        "windows", "android", "chrome", "safari", "swift", "python", "kotlin", "react", "node",
        "layout", "google", "youtube", "telegram", "instagram", "apple", "spotify", "discord",
        "server", "client", "status", "error", "config", "update", "install", "deploy", "readme",
        "license", "issue", "email", "login", "logout", "admin", "token", "music", "video", "photo",
        "image", "audio", "sound", "volume", "power", "sleep", "shutdown", "wake", "reset", "check",
        "sorry", "maybe", "really", "always", "never", "today", "tomorrow", "yesterday", "morning",
        "evening", "house", "office", "phone", "screen", "keyboard", "mouse", "button", "color",
        "theme", "style", "design", "share", "download", "upload", "search", "filter", "export",
        "import", "backup", "restore", "system", "device", "network", "router", "modem", "packet",
        "socket", "stream", "cache", "table", "query", "index", "field", "value", "string", "number",
        "array", "object", "class", "struct", "return", "async", "await", "print", "debug", "fresh",
        "ready", "fixed", "working", "broken", "release", "feature", "settings", "profile", "world",
        "github", "pages", "action", "actions", "workflow", "banner", "demo", "docs", "local",
    ]

    static let persianWords: Set<String> = [
        // Greetings & common expressions
        "سلام", "درود", "خوبی", "خوب", "خوبم", "چطوری", "چطور", "ممنون", "مرسی", "تشکر",
        "باشه", "باش", "بله", "آره", "اره", "نه", "خیر", "خیلی", "عالی", "قشنگ", "خوشگل",
        "لطف", "لطفا", "ببخشید", "سلامت", "موفق", "حتما", "شاید", "فقط", "ولی", "اما",
        "عزیز", "دوست", "رفیق", "داداش", "داش", "بابا", "مامان", "برادر", "خواهر",
        // Pronouns & particles
        "من", "تو", "او", "ما", "شما", "این", "اون", "آن", "همه", "هیچ", "کجا", "کی",
        "چرا", "چی", "چند", "چه", "چون", "مثل", "اگر", "اگه", "وقتی", "توی", "روی", "زیر",
        "پیش", "بعد", "قبل", "کنار", "وسط", "دیگه", "دیگر", "باز", "هنوز", "همیشه", "گاهی",
        "برای", "همین", "همان", "یکی", "دوتا", "تا", "با", "بی", "از", "به", "در", "که", "را", "رو",
        // Verbs & everyday speech
        "هست", "نیست", "بود", "نبود", "شد", "نشد", "میشه", "نمیشه", "میخوام", "نمیخوام",
        "میدونم", "نمیدونم", "میتونم", "نمیتونم", "بیا", "برو", "بگو", "ببین", "بده", "بگیر",
        "بذار", "بزار", "انجام", "درست", "درسته", "غلط", "بزن", "بکن", "کرد", "کردم", "کنم",
        "دارم", "ندارم", "داره", "نداره", "داریم", "داشت", "رفتم", "رفت", "اومدم", "اومد",
        "دیدم", "دیدی", "گفت", "گفتم", "میگم", "بگم", "باید", "نباید", "نیاز", "لازم",
        "صبر", "شروع", "پایان", "توقف", "ادامه", "اضافه", "حذف", "پاک", "تغییر", "اصلاح",
        "بفرست", "فرستادم", "بخوان", "بخون", "بنویس", "نوشتم", "باز", "بسته", "روشن", "خاموش",
        // Time & places
        "الان", "امروز", "فردا", "دیروز", "پسفردا", "صبح", "ظهر", "عصر", "شب", "امشب",
        "ساعت", "دقیقه", "ثانیه", "روز", "هفته", "ماه", "سال", "زمان", "وقت", "زود", "دیر",
        "خونه", "خانه", "باشگاه", "سرکار", "دفتر", "خیابون", "خیابان", "مسیر", "جاده", "سفر",
        "ماشین", "تاکسی", "اسنپ", "پیاده", "اتاق", "میز", "تخت", "حموم", "دوش",
        // Daily life & tech
        "پول", "خرید", "هزینه", "قسط", "حساب", "تراز", "بانک", "کارت",
        "برنامه", "اپ", "سایت", "صفحه", "گوشی", "موبایل", "لپتاپ", "کیبورد", "موس", "شارژ",
        "باتری", "نت", "اینترنت", "سرور", "لینک", "پیام", "چت", "نوت", "گزارش", "خلاصه",
        "آهنگ", "اهنگ", "موزیک", "پادکست", "فیلم", "سریال", "ویدیو", "عکس", "صدا", "ولوم",
        "چراغ", "نور", "آلارم", "الارم", "خواب", "بیدار", "صبحانه", "ناهار", "شام", "قهوه", "چای",
        "کار", "پروژه", "تست", "باگ", "خطا", "ارور", "مشکل", "حل", "ساده", "سخت", "راحت",
        "آسون", "کامل", "کوتاه", "بلند", "بزرگ", "کوچک", "جدید", "قدیمی", "سریع", "نرم",
        "تمیز", "مهم", "زیاد", "کم", "بیشتر", "کمتر", "بهتر", "بدتر", "خوبتر", "فکر", "ایده",
        "کمک", "سوال", "جواب", "تایید", "قبول", "منتظر", "آماده", "اماده", "آنلاین", "آفلاین",
        "فعلا", "بعدا", "تموم", "تمام", "واقعا", "اصلا", "حتی", "البته", "مخصوص", "معمولی",
        "پرهام", "ملیکا", "علی", "رضا", "محمد", "حسین", "مهدی", "سارا", "زهرا", "مریم",
        "فاطمه", "امیر", "نیما", "آرش", "سینا", "پویا", "پارسا", "کیان", "نگار", "نازنین",
        "دقیق", "تقریبا", "کاملا", "همون", "چطوره", "چندتا", "کدوم", "کیه", "چیه", "نیستم", "هستم",
        "تر", "زد", "دو", "تو", "یه", "هم", "یا", "سر", "ته", "بد", "پر", "نو", "کن", "شو", "ده",
        "هوشمند", "میکنم", "میکنی", "میکنیم", "میکنه", "بشه", "بشی", "باشم", "باشی", "خر", "کلمه",
        "ادیت", "قسمت", "آخر", "اخر", "نوشت", "داره", "دارم", "باگ", "نظر", "میاد", "قابلیت",
    ]

    /// Words that collide with English prepositions/words but are extremely common in Persian flow
    static let persianFlowOverrides: [String: String] = [
        "of": "خب",
    ]

    static func shouldAutoConvertToPersian(_ rawWord: String, inPersianFlow: Bool = false, editingConverted: Bool = false) -> String? {
        // Ignore very short or long tokens (allow 1-char suffix edits when backspacing into a Persian word)
        let minLen = editingConverted ? 1 : 2
        guard rawWord.count >= minLen && rawWord.count <= 24 else { return nil }
        // Ignore anything containing digits, URLs, paths, underscores, or symbols outside layout keys
        let lower = rawWord.lowercased()
        if inPersianFlow, let override = persianFlowOverrides[lower] {
            return override
        }
        if !editingConverted && englishWhitelist.contains(lower) { return nil }
        if LayoutMapper.shouldPreserveToken(rawWord) { return nil }
        if rawWord.contains(where: { $0.isNumber || $0 == "_" || $0 == "/" || $0 == "." || $0 == ":" || $0 == "-" }) {
            return nil
        }
        // Only auto-convert if all chars are ASCII letters or Persian-mapped punctuation ([, ], ;, ', ,)
        let allowedPunct: Set<Character> = ["[", "]", ";", "'", ","]
        if !rawWord.allSatisfy({ ($0.isASCII && $0.isLetter) || allowedPunct.contains($0) }) {
            return nil
        }
        let converted = LayoutMapper.convert(rawWord, direction: .enToFa)
        if editingConverted {
            return converted
        }
        if persianWords.contains(converted) {
            return converted
        }
        // Strong Persian signal: words containing [, ], ;, ', or mid-word , (never valid in plain English words)
        let hasMidComma = rawWord.dropLast().contains(",")
        let hasPersianKey = rawWord.contains(where: { ["[", "]", ";", "'"].contains($0) }) || hasMidComma
        if hasPersianKey && rawWord.count >= 3 {
            return converted
        }
        // Smart flow mode: once user is already typing Persian in this sentence,
        // convert non-English 2+ char tokens too (e.g. "jv"->"تر", "cn"->"زد", "n,"->"دو", "mvihl"->"پرهام").
        if inPersianFlow && rawWord.count >= 2 {
            return converted
        }
        return nil
    }

    /// Detects when the user accidentally typed a common English word on a Persian layout
    /// (e.g. "مثغخعف" -> "layout", "اثممخ" -> "hello").
    static func shouldAutoConvertToEnglish(_ rawWord: String) -> String? {
        guard rawWord.count >= 3 && rawWord.count <= 24 else { return nil }
        // Never touch words already recognized as valid Persian
        if persianWords.contains(rawWord) { return nil }
        // Must contain Persian letters (U+0600..U+06FF)
        let hasPersian = rawWord.unicodeScalars.contains { $0.value >= 0x0600 && $0.value <= 0x06FF }
        guard hasPersian else { return nil }
        let converted = LayoutMapper.convert(rawWord, direction: .faToEn)
        let lower = converted.lowercased()
        guard lower.allSatisfy({ $0.isASCII && $0.isLetter }) else { return nil }
        if englishWhitelist.contains(lower) {
            return converted
        }
        return nil
    }
}
