import Foundation

@main
struct TestRunner {
    static func main() {
        var failed = 0
        func check(_ input: String, _ expected: String, _ label: String) {
            let got = LayoutMapper.convert(input)
            if got != expected {
                print("FAIL [\(label)]: input='\(input)' expected='\(expected)' got='\(got)'")
                failed += 1
            } else {
                print("PASS [\(label)]: '\(input)' -> '\(got)'")
            }
        }

        check("sghl", "سلام", "basic en->fa")
        check("sghl ]x,vd", "سلام چطوری", "phrase en->fa")
        check("اثممخ صخقمی", "hello world", "phrase fa->en")
        check("sghl https://github.com", "سلام https://github.com", "preserve URL")
        check("sghl user@example.com", "سلام user@example.com", "preserve email")
        check("sghl @kmjustplay", "سلام @kmjustplay", "preserve @handle")
        check("12345", "12345", "preserve digits")

        let faEnChecks: [(String, String?, String)] = [
            ("مشغخعف", "layout", "live fa->en layout"),
            ("اثممخ", "hello", "live fa->en hello"),
            ("لخخلمث", "google", "live fa->en google"),
            ("سلام", nil, "keep valid persian"),
        ]
        for (input, expected, label) in faEnChecks {
            let got = WordDict.shouldAutoConvertToEnglish(input)
            if got != expected {
                print("FAIL [\(label)]: input='\(input)' expected='\(expected ?? "nil")' got='\(got ?? "nil")'")
                failed += 1
            } else {
                print("PASS [\(label)]: '\(input)' -> '\(got ?? "nil")'")
            }
        }

        if failed > 0 {
            print("TOTAL FAILED: \(failed)")
            exit(1)
        }
        print("ALL TESTS PASSED")
    }
}
