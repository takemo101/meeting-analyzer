import Foundation
import Testing
@testable import MeetingAnalyzerKit

@Suite("マイクのエコー除去の設定")
struct MicrophoneEchoCancellationTests {
    private func makeDefaults() -> UserDefaults {
        UserDefaults(suiteName: "echo-\(UUID().uuidString)")!
    }

    @Test("既定はオフ（会議アプリに届く本人の声を、小さくしない）")
    func defaultsOff() {
        #expect(!CapturePreferences().microphoneEchoCancellation)
        #expect(!CapturePreferences.load(makeDefaults()).microphoneEchoCancellation)
    }

    @Test("オンにした値は、保存して、読み込める")
    func roundTrip() {
        let defaults = makeDefaults()
        var preferences = CapturePreferences()
        preferences.microphoneEchoCancellation = true
        preferences.save(defaults)
        #expect(CapturePreferences.load(defaults).microphoneEchoCancellation)
    }
}
