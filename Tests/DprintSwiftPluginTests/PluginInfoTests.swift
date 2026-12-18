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

    @Test func pointsToTheReleasedConfigSchema() {
        #expect(
            PluginInfo.json["configSchemaUrl"]
                == .string("https://github.com/mridang/dprint-swift/releases/latest/download/schema.json"))
    }

    @Test func carriesTheFullLicenseText() {
        #expect(PluginInfo.licenseText.contains("Apache License"))
        #expect(PluginInfo.licenseText.contains("END OF TERMS AND CONDITIONS"))
    }
}
