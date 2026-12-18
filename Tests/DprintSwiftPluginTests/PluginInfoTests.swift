import Testing

@testable import DprintSwiftPlugin

struct PluginInfoTests {
    @Test func claimsSwiftFiles() {
        #expect(PluginInfo.fileMatching["fileExtensions"] == .array([.string("swift")]))
    }

    @Test func usesTheSwiftConfigKey() {
        #expect(PluginInfo.json["configKey"] == .string("swift"))
    }

    @Test func doesNotClaimRangeFormatting() {
        #expect(PluginInfo.json["supportsRangeFormatting"] == .bool(false))
    }
}
