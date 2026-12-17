import Foundation
import SwiftFormat

/// The configuration dprint hands to the plugin, resolved into swift-format settings.
public struct PluginConfiguration {
    public var swiftFormat: Configuration
    public var resolved: [String: Any]
    public var diagnostics: [[String: String]]
    public var global: [String: Any]
    public var plugin: [String: Any]

    /// Maps dprint's global settings and the `swift` plugin section onto a swift-format configuration.
    /// Plugin keys use swift-format's own names and win over the global settings.
    public init(global: [String: Any], plugin: [String: Any]) {
        var json: [String: Any] = ["version": 1]
        if let width = global["lineWidth"] as? Int {
            json["lineLength"] = width
        }
        if global["useTabs"] as? Bool == true {
            json["indentation"] = ["tabs": 1]
        } else if let width = global["indentWidth"] as? Int {
            json["indentation"] = ["spaces": width]
        }
        for (key, value) in plugin {
            json[key] = value
        }
        var diagnostics: [[String: String]] = []
        var configuration = Configuration()
        do {
            let data = try JSONSerialization.data(withJSONObject: json)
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
    public func overriding(_ overrides: [String: Any]) -> PluginConfiguration {
        guard !overrides.isEmpty else { return self }
        return PluginConfiguration(global: global, plugin: plugin.merging(overrides) { $1 })
    }
}
