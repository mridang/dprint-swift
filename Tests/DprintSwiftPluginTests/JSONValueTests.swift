import Testing

@testable import DprintSwiftPlugin

struct JSONValueTests {
    @Test func parsesNestedObjectsWithTypedNumbers() {
        let object = JSONValue.parseObject(Array(#"{"a":1,"b":1.5,"c":[true,null,"x"],"d":{"e":false}}"#.utf8))
        #expect(object["a"] == .int(1))
        #expect(object["b"] == .double(1.5))
        #expect(object["c"] == .array([.bool(true), .null, .string("x")]))
        #expect(object["d"] == .object(["e": .bool(false)]))
    }

    @Test func returnsAnEmptyObjectForInvalidJSON() {
        #expect(JSONValue.parseObject(Array("not json".utf8)).isEmpty)
        #expect(JSONValue.parseObject(Array("[1]".utf8)).isEmpty)
    }

    @Test func serializesWithSortedKeysAndUnescapedSlashes() {
        let value = JSONValue.object(["b": .int(2), "a": .string("x/y")])
        #expect(value.serialized == #"{"a":"x/y","b":2}"#)
    }

    @Test func roundTripsThroughSerialization() {
        let value = JSONValue.object(["list": .array([.int(1), .double(2.5), .null]), "ok": .bool(true)])
        #expect(JSONValue.parseObject(Array(value.serialized.utf8)) == value.objectValue)
    }
}

private extension JSONValue {
    var objectValue: [String: JSONValue] {
        if case .object(let object) = self { return object }
        return [:]
    }
}
