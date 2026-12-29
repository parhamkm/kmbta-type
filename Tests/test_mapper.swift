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

        if failed > 0 {
            print("TOTAL FAILED: \(failed)")
            exit(1)
        }
        print("ALL TESTS PASSED")
    }
}
