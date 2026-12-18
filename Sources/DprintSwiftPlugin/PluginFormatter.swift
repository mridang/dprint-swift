import FoundationEssentials
import SwiftFormat

/// The outcome of a dprint format request.
public enum FormatOutcome: Equatable {
    case unchanged
    case formatted(String)
    case failed(String)
}

/// Formats Swift source with swift-format.
public enum PluginFormatter {
    public static func format(source: String, filePath: String, configuration: PluginConfiguration) -> FormatOutcome {
        var output = ""
        var syntaxErrors: [String] = []
        do {
            try SwiftFormatter(configuration: configuration.swiftFormat).format(
                source: source,
                assumingFileURL: URL(fileURLWithPath: filePath),
                selection: .infinite,
                to: &output,
                parsingDiagnosticHandler: { diagnostic, location in
                    syntaxErrors.append("\(location.line):\(location.column): \(diagnostic.message)")
                }
            )
        } catch {
            return .failed(syntaxErrors.isEmpty ? "\(error)" : syntaxErrors.joined(separator: "\n"))
        }
        return output == source ? .unchanged : .formatted(output)
    }
}
