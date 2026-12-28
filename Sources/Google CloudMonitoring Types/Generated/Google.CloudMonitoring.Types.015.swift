import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelDescriptor: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var key: String?
        @Named("valueType")
        public var valueType: Google.CloudMonitoring.LabelDescriptor.ValueType?

        public init(description: String? = nil, key: String? = nil, valueType: Google.CloudMonitoring.LabelDescriptor.ValueType? = nil) {
            self.description = description
            self.key = key
            self.valueType = valueType
        }
    }
}

extension Google.CloudMonitoring.LabelDescriptor.ValueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STRING": .string
            case "BOOL": .bool
            case "INT64": .int64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "STRING"
        case .bool: "BOOL"
        case .int64: "INT64"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.LabelDescriptor {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case bool
        case int64
        case other(String)
    }
}
