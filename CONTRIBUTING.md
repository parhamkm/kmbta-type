# Contributing to KMBTA Type

Thanks for considering contributing. Every improvement—from a single missing Persian word to better macOS accessibility handling—is welcome.

## Common Contributions

- **Add missing words or overrides:** Edit `Sources/WordDict.swift` (`persianWords`, `englishWhitelist`, or `persianFlowOverrides`).
- **Improve layout mappings:** Update `Sources/LayoutMapper.swift` and add a matching test case in `Tests/test_mapper.swift`.
- **Refine macOS UI / event handling:** Edit `Sources/main.swift`.

## Before Opening a Pull Request

1. Run unit tests:
   ```bash
   swiftc -parse-as-library Sources/LayoutMapper.swift Sources/WordDict.swift Tests/test_mapper.swift -o /tmp/kmbta_type_test
   /tmp/kmbta_type_test
   ```
2. Verify the app bundle builds cleanly:
   ```bash
   ./build.sh
   ```
3. Keep the project **100% offline** with zero external dependencies and no telemetry.

## Reporting Bugs or Suggesting Words

- Open an issue describing what you typed, what you expected, and your macOS version.
- Use the **Word / Override Suggestion** template when proposing dictionary additions.
