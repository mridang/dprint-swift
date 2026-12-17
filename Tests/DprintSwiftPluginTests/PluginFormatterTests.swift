import Testing

@testable import DprintSwiftPlugin

struct PluginFormatterTests {
    private let configuration = PluginConfiguration(global: [:], plugin: [:])

    @Test func formatsMessySource() {
        let outcome = PluginFormatter.format(
            source: "func  foo( a:Int )->Int{ return a }\n",
            filePath: "a.swift",
            configuration: configuration
        )
        #expect(outcome == .formatted("func foo(a: Int) -> Int { return a }\n"))
    }

    @Test func reportsUnchangedForFormattedSource() {
        let outcome = PluginFormatter.format(
            source: "let value = 1\n",
            filePath: "a.swift",
            configuration: configuration
        )
        #expect(outcome == .unchanged)
    }

    @Test func leavesEmptySourceAlone() {
        let outcome = PluginFormatter.format(source: "", filePath: "a.swift", configuration: configuration)
        #expect(outcome == .unchanged)
    }

    @Test func failsOnSourceThatDoesNotParse() {
        let outcome = PluginFormatter.format(source: "func (", filePath: "a.swift", configuration: configuration)
        guard case .failed = outcome else {
            Issue.record("expected a failure, got \(outcome)")
            return
        }
    }
}
