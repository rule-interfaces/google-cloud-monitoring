import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValueDescriptor: Hashable, Sendable, JSON.Coded {
        public var key: String?
        @Named("metricKind")
        public var metricKind: Google.CloudMonitoring.ValueDescriptor.MetricKind?
        public var unit: String?
        @Named("valueType")
        public var valueType: Google.CloudMonitoring.ValueDescriptor.ValueType?

        public init(key: String? = nil, metricKind: Google.CloudMonitoring.ValueDescriptor.MetricKind? = nil, unit: String? = nil, valueType: Google.CloudMonitoring.ValueDescriptor.ValueType? = nil) {
            self.key = key
            self.metricKind = metricKind
            self.unit = unit
            self.valueType = valueType
        }
    }
}

extension Google.CloudMonitoring.ValueDescriptor.MetricKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "METRIC_KIND_UNSPECIFIED": .metricKindUnspecified
            case "GAUGE": .gauge
            case "DELTA": .delta
            case "CUMULATIVE": .cumulative
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metricKindUnspecified: "METRIC_KIND_UNSPECIFIED"
        case .gauge: "GAUGE"
        case .delta: "DELTA"
        case .cumulative: "CUMULATIVE"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.ValueDescriptor.ValueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VALUE_TYPE_UNSPECIFIED": .valueTypeUnspecified
            case "BOOL": .bool
            case "INT64": .int64
            case "DOUBLE": .double
            case "STRING": .string
            case "DISTRIBUTION": .distribution
            case "MONEY": .money
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valueTypeUnspecified: "VALUE_TYPE_UNSPECIFIED"
        case .bool: "BOOL"
        case .int64: "INT64"
        case .double: "DOUBLE"
        case .string: "STRING"
        case .distribution: "DISTRIBUTION"
        case .money: "MONEY"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.ValueDescriptor {
    public enum MetricKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metricKindUnspecified
        case gauge
        case delta
        case cumulative
        case other(String)
    }
}

extension Google.CloudMonitoring.ValueDescriptor {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valueTypeUnspecified
        case bool
        case int64
        case double
        case string
        case distribution
        case money
        case other(String)
    }
}
