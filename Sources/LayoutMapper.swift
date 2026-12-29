import Foundation

/// Bidirectional US QWERTY <-> Standard Persian keyboard layout converter.
/// 100% local, zero external dependencies, preserves URLs, emails, and @handles.
enum LayoutMapper {
    static let enToFa: [Character: Character] = [
        "q": "ض", "w": "ص", "e": "ث", "r": "ق", "t": "ف",
        "y": "غ", "u": "ع", "i": "ه", "o": "خ", "p": "ح",
        "[": "ج", "]": "چ",
        "a": "ش", "s": "س", "d": "ی", "f": "ب", "g": "ل",
        "h": "ا", "j": "ت", "k": "ن", "l": "م", ";": "ک",
        "'": "گ",
        "z": "ظ", "x": "ط", "c": "ز", "v": "ر", "b": "ذ",
        "n": "د", "m": "پ", ",": "و",
        "Q": "ض", "W": "ص", "E": "ث", "R": "ق", "T": "ف",
        "Y": "غ", "U": "ع", "I": "ه", "O": "خ", "P": "ح",
        "A": "ش", "S": "س", "D": "ی", "F": "ب", "G": "ل",
        "H": "آ", "J": "ت", "K": "ن", "L": "م",
        "Z": "ظ", "X": "ط", "C": "ژ", "V": "ر", "B": "ذ",
        "N": "د", "M": "پ",
        "?": "؟", "\\": "پ",
    ]

    static let faToEn: [Character: Character] = [
        "ض": "q", "ص": "w", "ث": "e", "ق": "r", "ف": "t",
        "غ": "y", "ع": "u", "ه": "i", "خ": "o", "ح": "p",
        "ج": "[", "چ": "]",
        "ش": "a", "س": "s", "ی": "d", "ي": "d", "ب": "f", "ل": "g",
        "ا": "h", "آ": "H", "ت": "j", "ن": "k", "م": "l", "ک": ";", "ك": ";",
        "گ": "'",
        "ظ": "z", "ط": "x", "ز": "c", "ژ": "C", "ر": "v", "ذ": "b",
        "د": "n", "پ": "m", "و": ",",
        "؟": "?",
    ]

    enum Direction {
        case enToFa
        case faToEn
    }

    static func detectDirection(_ text: String) -> Direction {
        var faCount = 0
        var enCount = 0
        for ch in text {
            if faToEn[ch] != nil {
                faCount += 1
            } else if ch.isASCII && ch.isLetter {
                enCount += 1
            }
        }
        return faCount >= enCount ? .faToEn : .enToFa
    }

    /// Returns true if a whitespace-delimited token should be kept untouched (URL, email, @handle, #tag, pure digits).
    static func shouldPreserveToken(_ token: String) -> Bool {
        let low = token.lowercased()
        if low.hasPrefix("http://") || low.hasPrefix("https://") || low.hasPrefix("www.") {
            return true
        }
        if token.contains("@") && !token.hasPrefix("@") {
            return true // email
        }
        if token.hasPrefix("@") || token.hasPrefix("#") {
            return true
        }
        if token.allSatisfy({ $0.isNumber || $0 == "." || $0 == "," || $0 == ":" || $0 == "-" }) {
            return true
        }
        return false
    }

    static func convert(_ text: String, direction: Direction? = nil) -> String {
        let dir = direction ?? detectDirection(text)
        let map = (dir == .enToFa) ? enToFa : faToEn

        // Preserve exact whitespace runs while checking each token individually
        var out = ""
        out.reserveCapacity(text.count)
        var token = ""

        func flushToken() {
            guard !token.isEmpty else { return }
            if shouldPreserveToken(token) {
                out.append(token)
            } else {
                for ch in token {
                    out.append(map[ch] ?? ch)
                }
            }
            token = ""
        }

        for ch in text {
            if ch.isWhitespace {
                flushToken()
                out.append(ch)
            } else {
                token.append(ch)
            }
        }
        flushToken()
        return out
    }
}
