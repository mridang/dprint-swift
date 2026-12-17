import Foundation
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
        do {
            try SwiftFormatter(configuration: configuration.swiftFormat).format(
                source: source,
                assumingFileURL: URL(fileURLWithPath: filePath),
                selection: .infinite,
                to: &output
            )
        } catch {
            return .failed("\(error)")
        }
        return output == source ? .unchanged : .formatted(output)
    }
}
