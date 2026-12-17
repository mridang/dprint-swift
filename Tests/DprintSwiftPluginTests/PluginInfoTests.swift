import Testing

@testable import DprintSwiftPlugin

struct PluginInfoTests {
    @Test func claimsSwiftFiles() {
        #expect(PluginInfo.fileMatching["fileExtensions"] as? [String] == ["swift"])
    }

    @Test func usesTheSwiftConfigKey() {
        #expect(PluginInfo.json["configKey"] as? String == "swift")
    }

    @Test func doesNotClaimRangeFormatting() {
        #expect(PluginInfo.json["supportsRangeFormatting"] as? Bool == false)
    }
}
