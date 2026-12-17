import DprintSwiftPlugin
import Foundation

// dprint Wasm plugin, schema version 4. Wasm is single threaded, so the state is global.
nonisolated(unsafe) private var shared = [UInt8]()
nonisolated(unsafe) private var configs = [UInt32: PluginConfiguration]()
nonisolated(unsafe) private var overrideConfig: [String: Any] = [:]
nonisolated(unsafe) private var filePath = "source.swift"
nonisolated(unsafe) private var formatted = [UInt8]()
nonisolated(unsafe) private var errorText = [UInt8]()

private func put(_ bytes: [UInt8]) -> UInt32 {
    shared = bytes
    return UInt32(bytes.count)
}

private func put(_ text: String) -> UInt32 { put(Array(text.utf8)) }

private func jsonString(_ object: Any) -> String {
    guard let data = try? JSONSerialization.data(withJSONObject: object, options: [.sortedKeys]) else { return "null" }
    return utf8String(data)
}

private func parseObject(_ bytes: [UInt8]) -> [String: Any] {
    (try? JSONSerialization.jsonObject(with: Data(bytes))) as? [String: Any] ?? [:]
}

@_expose(wasm, "dprint_plugin_version_4") @_cdecl("dprint_plugin_version_4")
func dprintPluginVersion4() -> UInt32 { 4 }

@_expose(wasm, "get_shared_bytes_ptr") @_cdecl("get_shared_bytes_ptr")
func getSharedBytesPtr() -> UnsafeRawPointer {
    shared.withUnsafeBytes { $0.baseAddress ?? UnsafeRawPointer(bitPattern: 1)! }
}

@_expose(wasm, "clear_shared_bytes") @_cdecl("clear_shared_bytes")
func clearSharedBytes(_ size: UInt32) -> UnsafeRawPointer {
    shared = [UInt8](repeating: 0, count: Int(size))
    return getSharedBytesPtr()
}

@_expose(wasm, "get_plugin_info") @_cdecl("get_plugin_info")
func getPluginInfo() -> UInt32 { put(jsonString(PluginInfo.json)) }

@_expose(wasm, "get_license_text") @_cdecl("get_license_text")
func getLicenseText() -> UInt32 { put(PluginInfo.licenseText) }

@_expose(wasm, "register_config") @_cdecl("register_config")
func registerConfig(_ id: UInt32) {
    let object = parseObject(shared)
    configs[id] = PluginConfiguration(
        global: object["global"] as? [String: Any] ?? [:],
        plugin: object["plugin"] as? [String: Any] ?? [:]
    )
}

@_expose(wasm, "release_config") @_cdecl("release_config")
func releaseConfig(_ id: UInt32) { configs[id] = nil }

@_expose(wasm, "get_config_diagnostics") @_cdecl("get_config_diagnostics")
func getConfigDiagnostics(_ id: UInt32) -> UInt32 { put(jsonString(configs[id]?.diagnostics ?? [])) }

@_expose(wasm, "get_resolved_config") @_cdecl("get_resolved_config")
func getResolvedConfig(_ id: UInt32) -> UInt32 { put(jsonString(configs[id]?.resolved ?? [:])) }

@_expose(wasm, "get_config_file_matching") @_cdecl("get_config_file_matching")
func getConfigFileMatching(_ id: UInt32) -> UInt32 { put(jsonString(PluginInfo.fileMatching)) }

@_expose(wasm, "set_override_config") @_cdecl("set_override_config")
func setOverrideConfig() { overrideConfig = parseObject(shared) }

@_expose(wasm, "set_file_path") @_cdecl("set_file_path")
func setFilePath() { filePath = utf8String(shared) }

@_expose(wasm, "format") @_cdecl("format")
func format(_ id: UInt32) -> UInt32 {
    guard let base = configs[id] else {
        errorText = Array("unknown config id".utf8)
        return 2
    }
    let outcome = PluginFormatter.format(
        source: utf8String(shared),
        filePath: filePath,
        configuration: base.overriding(overrideConfig)
    )
    switch outcome {
    case .unchanged:
        return 0
    case .formatted(let text):
        formatted = Array(text.utf8)
        return 1
    case .failed(let message):
        errorText = Array(message.utf8)
        return 2
    }
}

@_expose(wasm, "get_formatted_text") @_cdecl("get_formatted_text")
func getFormattedText() -> UInt32 { put(formatted) }

@_expose(wasm, "get_error_text") @_cdecl("get_error_text")
func getErrorText() -> UInt32 { put(errorText) }

private func utf8String(_ bytes: some Sequence<UInt8>) -> String {
    String(bytes: Array(bytes), encoding: .utf8) ?? ""
}
