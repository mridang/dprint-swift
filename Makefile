.PHONY: clean

# Lists git-ignored paths, and removes them only when DELETE=1 is set.
# Paths marked clean=keep in .gitattributes are never removed.
clean:
	git ls-files --others --ignored --exclude-standard --directory | sed 's:/$$::' | while IFS= read -r path; do \
		if git check-attr --all -- "$$path" | grep -q ': clean: keep$$'; then \
			echo "keep $$path"; \
		elif [ "$(DELETE)" = 1 ]; then \
			echo "remove $$path"; rm -rf -- "$$path"; \
		else \
			echo "would remove $$path"; \
		fi; \
	done

.PHONY: build patch-deps

WASM_SDK_VERSION ?= 6.4.4
WASM_SDK_CHECKSUM ?= 01e9c7af493f398d545050d5279901fff0fd9f3d0bd2fb345fd5ea862063a734
WASM_SDK_ID := swift-$(WASM_SDK_VERSION)-RELEASE_wasm

# Swaps Foundation for FoundationEssentials in the dependencies, so the Wasm file does not carry ICU data.
patch-deps:
	swift package resolve
	for patch in patches/*.patch; do \
		name=$$(basename "$$patch" .patch); \
		chmod -R u+w ".build/checkouts/$$name"; \
		if git -C ".build/checkouts/$$name" apply --check "$(CURDIR)/$$patch" 2>/dev/null; then \
			git -C ".build/checkouts/$$name" apply "$(CURDIR)/$$patch"; \
		else \
			git -C ".build/checkouts/$$name" apply --reverse --check "$(CURDIR)/$$patch" || exit 1; \
		fi; \
	done

# Builds build/swift.wasm with the Swift Wasm SDK and shrinks it with binaryen.
build: patch-deps
	swift sdk list | grep -qx "$(WASM_SDK_ID)" || swift sdk install \
		"https://download.swift.org/swift-$(WASM_SDK_VERSION)-release/wasm-sdk/swift-$(WASM_SDK_VERSION)-RELEASE/swift-$(WASM_SDK_VERSION)-RELEASE_wasm.artifactbundle.tar.gz" \
		--checksum $(WASM_SDK_CHECKSUM)
	swift build -c release --product dprint-plugin-swift --swift-sdk $(WASM_SDK_ID) \
		-Xswiftc -static-stdlib -Xswiftc -Osize -Xlinker --strip-all
	mkdir -p build
	npm install --no-save --no-package-lock --prefix .build/binaryen binaryen
	.build/binaryen/node_modules/binaryen/bin/wasm-opt --enable-bulk-memory --enable-sign-ext --enable-nontrapping-float-to-int \
		--enable-mutable-globals --enable-multivalue --enable-reference-types -Oz --strip-debug --strip-dwarf --strip-producers \
		.build/release/dprint-plugin-swift.wasm -o build/swift.wasm
	@version=$$(sed -n 's/.*static let version = "\(.*\)".*/\1/p' Sources/DprintSwiftPlugin/PluginInfo.swift); \
	checksum=$$(shasum -a 256 build/swift.wasm | cut -d " " -f 1); \
	printf '{"schemaVersion":1,"url":"https://github.com/mridang/dprint-swift/releases/download/v%s/swift.wasm","version":"%s","checksum":"%s"}\n' "$$version" "$$version" "$$checksum" > build/latest.json
	cp schema.json build/schema.json
