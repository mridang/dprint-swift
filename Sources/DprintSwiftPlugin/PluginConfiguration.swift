import FoundationEssentials
import SwiftFormat

/// The configuration dprint hands to the plugin, resolved into swift-format settings.
public struct PluginConfiguration {
    public var swiftFormat: Configuration
    public var resolved: [String: JSONValue]
    public var diagnostics: [[String: String]]
    public var global: [String: JSONValue]
    public var plugin: [String: JSONValue]

    /// Maps dprint's global settings and the `swift` plugin section onto a swift-format configuration.
    /// Plugin keys use swift-format's own names and win over the global settings.
    public init(global: [String: JSONValue], plugin: [String: JSONValue], strict: Bool) {
        var json: [String: JSONValue] = ["version": .int(1)]
        if case .int(let width)? = global["lineWidth"] {
            json["lineLength"] = .int(width)
        }
        if global["useTabs"] == .bool(true) {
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
        self.global = global
        self.plugin = plugin
    }

    /// Returns this configuration with the per-file override settings applied on top.
    public func overriding(_ overrides: [String: Int]) -> PluginConfiguration {
        guard !overrides.isEmpty else { return self }
        let overrides = overrides.mapValues { JSONValue.int($0) }
        return PluginConfiguration(global: global, plugin: plugin.merging(overrides) { $1 }, strict: false)
    }
}
