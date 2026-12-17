# dprint-swift

dprint-swift is a [dprint](https://dprint.dev) plugin that formats Swift code with [swift-format](https://github.com/swiftlang/swift-format). The plugin is a WebAssembly file built from swift-format's own `SwiftFormat` library, so it formats exactly like `swift format` and needs no Swift toolchain on the machine that runs it.

## Usage

Add the plugin to your dprint configuration.

```json
{
  "$schema": "https://dprint.dev/schemas/v0.json",
  "plugins": [
    "https://github.com/mridang/dprint-swift/releases/download/v1.0.0/swift.wasm"
  ],
  "includes": ["**/*.swift"]
}
```

```bash
dprint fmt
```

## Configuration

The plugin reads dprint's `lineWidth`, `indentWidth` and `useTabs` settings. Every key in the `swift` section is passed to swift-format as is, so any option from a `.swift-format` file works there and wins over the global settings.

```json
{
  "swift": {
    "lineLength": 120,
    "indentation": { "spaces": 4 },
    "respectsExistingLineBreaks": true
  }
}
```

## Building

The build needs the Swift 6.4 toolchain and its Wasm SDK. `make build` installs the SDK when it is missing and writes `build/swift.wasm`.

```bash
make build
swift test
```

## License

Apache License 2.0.
