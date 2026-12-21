import FoundationEssentials
import SwiftFormat

/// The configuration dprint hands to the plugin, resolved into swift-format settings.
public struct PluginConfiguration {
    public var swiftFormat: Configuration
    var resolved: [String: JSONValue]
    public var diagnostics: [[String: String]]
    public var global: [String: String]
    public let plugin: [String: JSONValue]

    /// Maps dprint's global settings and the `swift` plugin section onto a swift-format configuration.
    /// Plugin keys use swift-format's own names and win over the global settings.
    public init(global: [String: JSONValue], plugin: [String: JSONValue]) {
        var json: [String: JSONValue] = ["version": .int(1)]
        if case .int(let width)? = global["lineWidth"] {
            json["lineLength"] = .int(width)
        }
        if case .bool(true)? = global["useTabs"] {
            json["indentation"] = .object(["tabs": .int(1)])
        } else if case .int(let width)? = global["indentWidth"] {
            json["indentation"] = .object(["spaces": .int(width)])
        }
        for (key, value) in plugin {
            json[key] = value
        }
        var diagnostics: [[String: String]] = []
        var configuration = Configuration()
        do {
            let data = try JSONEncoder().encode(json)
            configuration = try Configuration(data: data)
        } catch {
            diagnostics.append(["propertyName": "", "message": "\(error)"])
        }
        self.swiftFormat = configuration
        self.resolved = json
        self.diagnostics = diagnostics
        self.global = global.compactMapValues { if case .string(let text) = $0 { return text } else { return nil } }
        self.plugin = plugin
    }

    /// Returns this configuration with the per-file override settings applied on top.
    public func overriding(_ overrides: [String: JSONValue]) -> PluginConfiguration {
        guard !overrides.isEmpty else { return self }
        return PluginConfiguration(global: global.mapValues { JSONValue.string($0) }, plugin: plugin.merging(overrides) { $1 })
    }
}
