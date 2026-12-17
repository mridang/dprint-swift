import Foundation

/// The static facts dprint asks the plugin for.
public enum PluginInfo {
    public static let version = "0.0.0"

    public static var json: [String: Any] {
        [
            "name": "dprint-plugin-swift",
            "version": version,
            "configKey": "swift",
            "helpUrl": "https://github.com/mridang/dprint-swift",
            "configSchemaUrl": "",
            "supportsRangeFormatting": false,
        ]
    }

    public static var fileMatching: [String: Any] { ["fileExtensions": ["swift"], "fileNames": [String]()] }

    public static let licenseText = "Apache License 2.0. Includes swift-format and swift-syntax."
}
