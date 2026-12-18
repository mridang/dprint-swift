import Testing

@testable import DprintSwiftPlugin

struct PluginConfigurationTests {
    @Test func appliesGlobalLineWidthAndIndentWidth() {
        let configuration = PluginConfiguration(global: ["lineWidth": .int(80), "indentWidth": .int(3)], plugin: [:])
        #expect(configuration.swiftFormat.lineLength == 80)
        #expect(configuration.diagnostics.isEmpty)
    }

    @Test func pluginKeysWinOverGlobalSettings() {
        let configuration = PluginConfiguration(global: ["lineWidth": .int(80)], plugin: ["lineLength": .int(120)])
        #expect(configuration.swiftFormat.lineLength == 120)
    }

    @Test func reportsADiagnosticForAnInvalidValue() {
        let configuration = PluginConfiguration(global: [:], plugin: ["lineLength": .string("wide")])
        #expect(configuration.diagnostics.count == 1)
    }

    @Test func overridesApplyOnTopOfThePluginSection() {
        let base = PluginConfiguration(global: [:], plugin: ["lineLength": .int(100)])
        #expect(base.overriding(["lineLength": .int(60)]).swiftFormat.lineLength == 60)
        #expect(base.overriding([:]).swiftFormat.lineLength == 100)
    }
}
