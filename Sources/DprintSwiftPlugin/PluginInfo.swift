import FoundationEssentials

/// The static facts dprint asks the plugin for.
public enum PluginInfo {
    public static let version = "1.0.1"

    public static var json: [String: JSONValue] {
        [
            "name": .string("dprint-plugin-swift"),
            "version": .string(version),
            "configKey": .string("swift"),
            "helpUrl": .string("https://github.com/mridang/dprint-swift"),
            "configSchemaUrl": .string(""),
            "supportsRangeFormatting": .bool(false),
        ]
    }

    public static var fileMatching: [String: JSONValue] {
        ["fileExtensions": .array([.string("swift")]), "fileNames": .array([])]
    }

    public static let licenseText = "Apache License 2.0. Includes swift-format and swift-syntax."
}
