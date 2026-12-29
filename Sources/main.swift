import AppKit
import Carbon
import SwiftUI

final class TypeState: ObservableObject {
    @Published var enabled: Bool = true
    @Published var autoLive: Bool = true
    @Published var autoSwitchLayout: Bool = true
    @Published var justCopied: Bool = false
    @Published var sampleInput: String = "sghl oj,vd"
    @Published var lastStatus: String = "Live Auto-Convert ON"
    @Published var hasAccessibility: Bool = AXIsProcessTrusted()

    var convertedPreview: String {
        LayoutMapper.convert(sampleInput)
    }

    func refreshPermission() {
        hasAccessibility = AXIsProcessTrusted()
    }
}

struct Keycap: View {
    let label: String
    var body: some View {
        Text(label)
            .font(.system(size: 9, weight: .semibold, design: .monospaced))
            .foregroundColor(.secondary)
            .padding(.horizontal, 5)
            .padding(.vertical, 2)
            .background(Color.primary.opacity(0.06))
            .clipShape(RoundedRectangle(cornerRadius: 4))
    }
}

struct MenuPopoverView: View {
    @ObservedObject var state: TypeState
    var onRequestAccessibility: () -> Void
    var onQuit: () -> Void

    private var dirLabel: String {
        LayoutMapper.detectDirection(state.sampleInput) == .enToFa ? "EN → FA" : "FA → EN"
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header
            HStack(spacing: 9) {
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(state.enabled ? Color.primary.opacity(0.92) : Color.primary.opacity(0.18))
                        .frame(width: 28, height: 28)
                    Text("فا")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(state.enabled ? Color(NSColor.windowBackgroundColor) : .secondary)
                }
                VStack(alignment: .leading, spacing: 1) {
                    Text("KMBTA Type")
                        .font(.system(size: 13.5, weight: .bold, design: .rounded))
                    HStack(spacing: 4) {
                        Circle()
                            .fill(state.hasAccessibility && state.enabled ? Color.green : (state.enabled ? Color.orange : Color.secondary.opacity(0.5)))
                            .frame(width: 5.5, height: 5.5)
                        Text(!state.enabled ? "Paused" : (state.hasAccessibility ? "Live · Listening" : "Needs Accessibility"))
                            .font(.system(size: 9.5, weight: .medium))
                            .foregroundColor(.secondary)
                    }
                }
                Spacer()
                Toggle("", isOn: $state.enabled)
                    .toggleStyle(.switch)
                    .controlSize(.mini)
                    .labelsHidden()
            }

            if !state.hasAccessibility {
                Button(action: onRequestAccessibility) {
                    VStack(alignment: .leading, spacing: 2) {
                        HStack(spacing: 6) {
                            Image(systemName: "lock.open.fill")
                                .font(.system(size: 10))
                            Text("Enable Accessibility")
                                .font(.system(size: 10.5, weight: .semibold))
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .font(.system(size: 9, weight: .semibold))
                        }
                        Text("If already listed, remove (−) and re-add KMBTA Type.")
                            .font(.system(size: 9))
                            .opacity(0.85)
                    }
                    .foregroundColor(.orange)
                    .padding(9)
                    .background(Color.orange.opacity(0.11))
                    .overlay(
                        RoundedRectangle(cornerRadius: 9)
                            .stroke(Color.orange.opacity(0.28), lineWidth: 0.8)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 9))
                }
                .buttonStyle(.plain)
            }

            // Mode switches card
            VStack(spacing: 8) {
                HStack {
                    Image(systemName: "bolt.fill")
                        .font(.system(size: 9.5))
                        .foregroundColor(state.autoLive ? .primary : .secondary)
                        .frame(width: 14)
                    Text("Live convert on Space")
                        .font(.system(size: 11, weight: .medium))
                    Spacer()
                    Toggle("", isOn: $state.autoLive)
                        .toggleStyle(.switch)
                        .controlSize(.mini)
                        .labelsHidden()
                }
                Divider().opacity(0.5)
                HStack {
                    Image(systemName: "globe")
                        .font(.system(size: 9.5))
                        .foregroundColor(state.autoSwitchLayout ? .primary : .secondary)
                        .frame(width: 14)
                    Text("Auto-switch to Persian layout")
                        .font(.system(size: 11, weight: .medium))
                    Spacer()
                    Toggle("", isOn: $state.autoSwitchLayout)
                        .toggleStyle(.switch)
                        .controlSize(.mini)
                        .labelsHidden()
                }
            }
            .padding(10)
            .background(Color.primary.opacity(0.04))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.primary.opacity(0.07), lineWidth: 0.7)
            )
            .clipShape(RoundedRectangle(cornerRadius: 10))

            // Quick Sandbox Converter
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text("QUICK CONVERT")
                        .font(.system(size: 8.5, weight: .bold))
                        .foregroundColor(.secondary)
                        .tracking(0.8)
                    Spacer()
                    Text(dirLabel)
                        .font(.system(size: 8.5, weight: .semibold, design: .monospaced))
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 5)
                        .padding(.vertical, 1.5)
                        .background(Color.primary.opacity(0.06))
                        .clipShape(Capsule())
                }
                TextField("sghl oj,vd  ·  اثممخ", text: $state.sampleInput)
                    .textFieldStyle(.plain)
                    .font(.system(size: 11.5))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 6)
                    .background(Color.primary.opacity(0.05))
                    .clipShape(RoundedRectangle(cornerRadius: 7))

                HStack(spacing: 8) {
                    Text(state.convertedPreview)
                        .font(.system(size: 13.5, weight: .semibold))
                        .lineLimit(2)
                        .textSelection(.enabled)
                    Spacer()
                    Button(action: {
                        NSPasteboard.general.clearContents()
                        NSPasteboard.general.setString(state.convertedPreview, forType: .string)
                        state.lastStatus = "Copied to clipboard"
                        state.justCopied = true
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) { state.justCopied = false }
                    }) {
                        Image(systemName: state.justCopied ? "checkmark" : "doc.on.doc")
                            .font(.system(size: 10.5, weight: .semibold))
                            .foregroundColor(state.justCopied ? .green : .secondary)
                            .frame(width: 24, height: 24)
                            .background(Color.primary.opacity(0.06))
                            .clipShape(RoundedRectangle(cornerRadius: 6))
                    }
                    .buttonStyle(.plain)
                    .help("Copy converted text")
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 7)
                .background(Color.primary.opacity(0.04))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.primary.opacity(0.07), lineWidth: 0.7)
                )
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }

            // Shortcut hints
            HStack(spacing: 6) {
                HStack(spacing: 3) { Keycap(label: "⌥⌘L"); Text("Convert").font(.system(size: 9)).foregroundColor(.secondary) }
                Spacer()
                HStack(spacing: 3) { Keycap(label: "⌥⌘Z"); Text("Undo").font(.system(size: 9)).foregroundColor(.secondary) }
                Spacer()
                HStack(spacing: 3) { Keycap(label: "⇧⇧"); Text("Select").font(.system(size: 9)).foregroundColor(.secondary) }
            }

            Divider().opacity(0.45)

            // Footer
            HStack {
                Text(state.lastStatus)
                    .font(.system(size: 9.5, weight: .medium))
                    .foregroundColor(.secondary)
                    .lineLimit(1)
                Spacer()
                Button("Quit", action: onQuit)
                    .buttonStyle(.plain)
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(.secondary)
            }
        }
        .padding(14)
        .frame(width: 292)
        .onAppear { state.refreshPermission() }
    }
}

final class AppDelegate: NSObject, NSApplicationDelegate {
    private var statusItem: NSStatusItem!
    private var popover: NSPopover!
    private let state = TypeState()
    private var flagsGlobal: Any?
    private var keyGlobal: Any?
    private var clickGlobal: Any?
    private var rightShiftHeld = false
    private var lastRightShiftTap: TimeInterval = 0
    private var wordBuffer: String = ""
    private var isInjecting: Bool = false
    private var lastAutoConvertAt: TimeInterval = 0
    private var editingConvertedWord: Bool = false
    private var lastUndo: (original: String, converted: String)? = nil
    private var eventTap: CFMachPort?
    private var tapSource: CFRunLoopSource?
    private var permTimer: Timer?

    private func logDiag(_ msg: String) {
        let line = "[\(Date())] \(msg)\n"
        let p = "/tmp/kmbta-type.log"
        if let h = FileHandle(forWritingAtPath: p) {
            h.seekToEndOfFile()
            if let d = line.data(using: .utf8) { h.write(d) }
            try? h.close()
        } else {
            try? line.write(toFile: p, atomically: true, encoding: .utf8)
        }
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        if let btn = statusItem.button {
            if let img = NSImage(systemSymbolName: "keyboard", accessibilityDescription: "KMBTA Type") {
                img.isTemplate = true
                btn.image = img
            } else {
                btn.title = "اب"
            }
            btn.target = self
            btn.action = #selector(togglePopover)
        }

        popover = NSPopover()
        popover.behavior = .transient
        popover.contentViewController = NSHostingController(
            rootView: MenuPopoverView(
                state: state,
                onRequestAccessibility: { [weak self] in
                    if let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility") {
                        NSWorkspace.shared.open(url)
                    }
                    let opts = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true] as CFDictionary
                    _ = AXIsProcessTrustedWithOptions(opts)
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                        self?.state.refreshPermission()
                    }
                },
                onQuit: { NSApp.terminate(nil) }
            )
        )

        installHotkeys()
        installEventTapIfTrusted()
        logDiag("LAUNCH axTrusted=\(AXIsProcessTrusted()) tapActive=\(eventTap != nil) bundle=\(Bundle.main.bundlePath)")

        permTimer = Timer.scheduledTimer(withTimeInterval: 1.5, repeats: true) { [weak self] _ in
            guard let self else { return }
            let trusted = AXIsProcessTrusted()
            if trusted != self.state.hasAccessibility {
                self.state.hasAccessibility = trusted
                self.logDiag("AX_CHANGED trusted=\(trusted)")
            }
            if trusted && self.eventTap == nil {
                self.installEventTapIfTrusted()
            }
        }

        // Pop open once on launch so the user sees it immediately (even on notched MacBooks)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { [weak self] in
            self?.togglePopover()
        }
    }

    private func installEventTapIfTrusted() {
        guard AXIsProcessTrusted(), eventTap == nil else { return }
        let mask: CGEventMask = (1 << CGEventType.keyDown.rawValue) | (1 << CGEventType.flagsChanged.rawValue)
        let refcon = Unmanaged.passUnretained(self).toOpaque()
        guard let tap = CGEvent.tapCreate(
            tap: .cgSessionEventTap,
            place: .headInsertEventTap,
            options: .defaultTap,
            eventsOfInterest: mask,
            callback: { _, type, event, refcon in
                guard let refcon else { return Unmanaged.passUnretained(event) }
                let me = Unmanaged<AppDelegate>.fromOpaque(refcon).takeUnretainedValue()
                if type == .tapDisabledByTimeout || type == .tapDisabledByUserInput {
                    if let t = me.eventTap { CGEvent.tapEnable(tap: t, enable: true) }
                    return Unmanaged.passUnretained(event)
                }
                if type == .keyDown {
                    me.handleCGKeyDown(event)
                }
                return Unmanaged.passUnretained(event)
            },
            userInfo: refcon
        ) else {
            logDiag("TAP_CREATE_FAILED")
            return
        }
        eventTap = tap
        let src = CFMachPortCreateRunLoopSource(kCFAllocatorDefault, tap, 0)
        tapSource = src
        CFRunLoopAddSource(CFRunLoopGetMain(), src, .commonModes)
        CGEvent.tapEnable(tap: tap, enable: true)
        logDiag("TAP_ACTIVE")
    }

    private func handleCGKeyDown(_ cgEvent: CGEvent) {
        guard state.enabled, !isInjecting else { return }
        if let nsEvent = NSEvent(cgEvent: cgEvent) {
            handleKeyDown(nsEvent)
        }
    }

    @objc private func togglePopover() {
        guard let btn = statusItem.button else { return }
        if popover.isShown {
            popover.performClose(nil)
        } else {
            state.refreshPermission()
            NSApp.activate(ignoringOtherApps: true)
            popover.show(relativeTo: btn.bounds, of: btn, preferredEdge: .minY)
        }
    }

    private func installHotkeys() {
        // 1. Double-tap Right Shift (keyCode 60)
        flagsGlobal = NSEvent.addGlobalMonitorForEvents(matching: .flagsChanged) { [weak self] ev in
            guard let self, self.state.enabled else { return }
            if ev.keyCode == 60 {
                let down = ev.modifierFlags.intersection(.deviceIndependentFlagsMask).contains(.shift)
                if down && !self.rightShiftHeld {
                    self.rightShiftHeld = true
                    let now = ProcessInfo.processInfo.systemUptime
                    if now - self.lastRightShiftTap < 0.38 {
                        self.lastRightShiftTap = 0
                        self.convertSelectedTextInPlace()
                    } else {
                        self.lastRightShiftTap = now
                    }
                } else if !down {
                    self.rightShiftHeld = false
                }
            }
        }

        // 2. Live word-boundary Auto-Convert + Option+Cmd+L manual convert + Option+Cmd+Z undo
        clickGlobal = NSEvent.addGlobalMonitorForEvents(matching: [.leftMouseDown, .rightMouseDown]) { [weak self] _ in
            self?.wordBuffer = ""
            self?.editingConvertedWord = false
        }

        keyGlobal = NSEvent.addGlobalMonitorForEvents(matching: .keyDown) { [weak self] ev in
            guard let self, self.eventTap == nil else { return }
            self.handleKeyDown(ev)
        }
    }

    private func handleKeyDown(_ ev: NSEvent) {
        guard self.state.enabled, !self.isInjecting else { return }
        let mods = ev.modifierFlags.intersection(.deviceIndependentFlagsMask)

        // Option + Command + L (manual convert selection)
        if ev.keyCode == 37 && mods == [.command, .option] {
            self.wordBuffer = ""
            self.convertSelectedTextInPlace()
            return
        }

        // Option + Command + Z (undo last live auto-convert)
        if ev.keyCode == 6 && mods == [.command, .option], let undo = self.lastUndo {
            self.lastUndo = nil
            self.wordBuffer = ""
            self.replaceTypedChars(count: undo.converted.count + 1, with: undo.original + " ")
            DispatchQueue.main.async { self.state.lastStatus = "Reverted → \(undo.original)" }
            return
        }

        // Reset buffer on shortcuts, navigation, or Return/Tab/Esc
        if mods.contains(.command) || mods.contains(.control) {
            self.wordBuffer = ""
            self.editingConvertedWord = false
            return
        }
        if [36, 76, 48, 53, 123, 124, 125, 126].contains(ev.keyCode) {
            self.wordBuffer = ""
            self.editingConvertedWord = false
            return
        }
        // Backspace deletes last char in buffer; if pressed right after an auto-convert,
        // flag edit mode so even 1-char suffixes (e.g. "d" -> "ی", "id" -> "هی") convert on Space.
        if ev.keyCode == 51 {
            if !self.wordBuffer.isEmpty {
                self.wordBuffer.removeLast()
            } else {
                let now = ProcessInfo.processInfo.systemUptime
                if (now - self.lastAutoConvertAt) < 15.0 {
                    self.editingConvertedWord = true
                }
            }
            return
        }

        // Word boundary: Space (keyCode 49)
        if ev.keyCode == 49 {
            let candidate = self.wordBuffer
            let isEditing = self.editingConvertedWord
            self.wordBuffer = ""
            self.editingConvertedWord = false
            let now = ProcessInfo.processInfo.systemUptime
            let inFlow = (now - self.lastAutoConvertAt) < 15.0
            let hasPersianChars = candidate.unicodeScalars.contains { $0.value >= 0x0600 && $0.value <= 0x06FF }

            if hasPersianChars {
                if self.state.autoLive, let enWord = WordDict.shouldAutoConvertToEnglish(candidate) {
                    self.lastAutoConvertAt = 0
                    self.lastUndo = (original: candidate, converted: enWord)
                    self.logDiag("CONVERT_FA_EN '\(candidate)' -> '\(enWord)'")
                    self.replaceTypedChars(count: candidate.count + 1, with: enWord + " ")
                    if self.state.autoSwitchLayout {
                        self.switchToEnglishInputSource()
                    }
                    DispatchQueue.main.async { self.state.lastStatus = "\(candidate) → \(enWord)" }
                }
                return
            }

            if self.state.autoLive, let faWord = WordDict.shouldAutoConvertToPersian(candidate, inPersianFlow: inFlow, editingConverted: isEditing) {
                self.lastAutoConvertAt = now
                self.lastUndo = (original: candidate, converted: faWord)
                self.logDiag("CONVERT '\(candidate)' -> '\(faWord)' (flow=\(inFlow), edit=\(isEditing))")
                self.replaceTypedChars(count: candidate.count + 1, with: faWord + " ")
                if self.state.autoSwitchLayout {
                    self.switchToPersianInputSource()
                }
                DispatchQueue.main.async { self.state.lastStatus = "\(candidate) → \(faWord)" }
            } else if !candidate.isEmpty {
                self.logDiag("SKIP '\(candidate)' (flow=\(inFlow), edit=\(isEditing), auto=\(self.state.autoLive))")
            }
            return
        }

        // Accumulate ASCII or Persian typing chars into current word buffer
        if let chars = ev.characters, chars.count == 1, let ch = chars.first {
            let isPersian = ch.unicodeScalars.contains { $0.value >= 0x0600 && $0.value <= 0x06FF }
            if (ch.isASCII && ch.isLetter) || ["[", "]", ";", "'", ","].contains(ch) || isPersian {
                self.wordBuffer.append(ch)
                if self.wordBuffer.count > 32 { self.wordBuffer = "" }
            } else {
                self.wordBuffer = ""
            }
        }
    }

    private func replaceTypedChars(count: Int, with text: String) {
        guard AXIsProcessTrusted() else { return }
        isInjecting = true
        let src = CGEventSource(stateID: .hidSystemState)
        // Small tick so the triggering Space lands before we backspace it cleanly
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.015) {
            for _ in 0..<count {
                if let d = CGEvent(keyboardEventSource: src, virtualKey: 51, keyDown: true) { d.post(tap: .cghidEventTap) }
                if let u = CGEvent(keyboardEventSource: src, virtualKey: 51, keyDown: false) { u.post(tap: .cghidEventTap) }
            }
            // Type replacement Unicode string directly (zero clipboard clobbering!)
            let utf16 = Array(text.utf16)
            if let d = CGEvent(keyboardEventSource: src, virtualKey: 0, keyDown: true) {
                d.keyboardSetUnicodeString(stringLength: utf16.count, unicodeString: utf16)
                d.post(tap: .cghidEventTap)
            }
            if let u = CGEvent(keyboardEventSource: src, virtualKey: 0, keyDown: false) {
                u.keyboardSetUnicodeString(stringLength: utf16.count, unicodeString: utf16)
                u.post(tap: .cghidEventTap)
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.04) {
                self.isInjecting = false
            }
        }
    }

    private func switchToEnglishInputSource() {
        guard let list = TISCreateInputSourceList(nil, false)?.takeRetainedValue() as? [TISInputSource] else { return }
        for src in list {
            guard let idPtr = TISGetInputSourceProperty(src, kTISPropertyInputSourceID) else { continue }
            let id = Unmanaged<CFString>.fromOpaque(idPtr).takeUnretainedValue() as String
            if id == "com.apple.keylayout.ABC" || id == "com.apple.keylayout.US" || id.lowercased().contains(".us") {
                if let current = TISCopyCurrentKeyboardInputSource()?.takeRetainedValue(),
                   let curPtr = TISGetInputSourceProperty(current, kTISPropertyInputSourceID) {
                    let curId = Unmanaged<CFString>.fromOpaque(curPtr).takeUnretainedValue() as String
                    if curId == id { return }
                }
                TISSelectInputSource(src)
                logDiag("SWITCH_LAYOUT -> \(id)")
                return
            }
        }
    }

    private func switchToPersianInputSource() {
        guard let list = TISCreateInputSourceList(nil, false)?.takeRetainedValue() as? [TISInputSource] else { return }
        for src in list {
            guard let idPtr = TISGetInputSourceProperty(src, kTISPropertyInputSourceID),
                  let langPtr = TISGetInputSourceProperty(src, kTISPropertyInputSourceLanguages) else { continue }
            let id = Unmanaged<CFString>.fromOpaque(idPtr).takeUnretainedValue() as String
            let langs = Unmanaged<CFArray>.fromOpaque(langPtr).takeUnretainedValue() as? [String] ?? []
            if id.lowercased().contains("persian") || langs.contains("fa") {
                if let current = TISCopyCurrentKeyboardInputSource()?.takeRetainedValue(),
                   let curPtr = TISGetInputSourceProperty(current, kTISPropertyInputSourceID) {
                    let curId = Unmanaged<CFString>.fromOpaque(curPtr).takeUnretainedValue() as String
                    if curId == id { return }
                }
                TISSelectInputSource(src)
                logDiag("SWITCH_LAYOUT -> \(id)")
                return
            }
        }
    }

    private func postKey(_ keyCode: CGKeyCode, flags: CGEventFlags) {
        let src = CGEventSource(stateID: .hidSystemState)
        if let down = CGEvent(keyboardEventSource: src, virtualKey: keyCode, keyDown: true) {
            down.flags = flags
            down.post(tap: .cghidEventTap)
        }
        if let up = CGEvent(keyboardEventSource: src, virtualKey: keyCode, keyDown: false) {
            up.flags = flags
            up.post(tap: .cghidEventTap)
        }
    }

    private func convertSelectedTextInPlace() {
        guard AXIsProcessTrusted() else {
            DispatchQueue.main.async { self.state.lastStatus = "Accessibility required" }
            return
        }
        let pb = NSPasteboard.general
        let savedString = pb.string(forType: .string)
        let prevCount = pb.changeCount

        // Trigger Cmd+C on active selection
        postKey(8, flags: .maskCommand)

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.09) {
            guard pb.changeCount != prevCount, let raw = pb.string(forType: .string), !raw.isEmpty else {
                self.state.lastStatus = "No text selected"
                return
            }
            let converted = LayoutMapper.convert(raw)
            guard converted != raw else { return }

            pb.clearContents()
            pb.setString(converted, forType: .string)
            self.postKey(9, flags: .maskCommand) // Cmd+V

            let dirLabel = LayoutMapper.detectDirection(raw) == .enToFa ? "EN→FA" : "FA→EN"
            self.state.lastStatus = "Converted (\(dirLabel))"

            // Restore user's original clipboard after paste settles
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                if let saved = savedString {
                    pb.clearContents()
                    pb.setString(saved, forType: .string)
                }
            }
        }
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
