import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectdValue: Hashable, Sendable, JSON.Coded {
        @Named("dataSourceName")
        public var dataSourceName: String?
        @Named("dataSourceType")
        public var dataSourceType: Google.CloudMonitoring.CollectdValue.DataSourceType?
        public var value: Google.CloudMonitoring.TypedValue?

        public init(dataSourceName: String? = nil, dataSourceType: Google.CloudMonitoring.CollectdValue.DataSourceType? = nil, value: Google.CloudMonitoring.TypedValue? = nil) {
            self.dataSourceName = dataSourceName
            self.dataSourceType = dataSourceType
            self.value = value
        }
    }
}

extension Google.CloudMonitoring.CollectdValue.DataSourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNSPECIFIED_DATA_SOURCE_TYPE": .unspecifiedDataSourceType
            case "GAUGE": .gauge
            case "COUNTER": .counter
            case "DERIVE": .derive
            case "ABSOLUTE": .absolute
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unspecifiedDataSourceType: "UNSPECIFIED_DATA_SOURCE_TYPE"
        case .gauge: "GAUGE"
        case .counter: "COUNTER"
        case .derive: "DERIVE"
        case .absolute: "ABSOLUTE"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.CollectdValue {
    public enum DataSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unspecifiedDataSourceType
        case gauge
        case counter
        case derive
        case absolute
        case other(String)
    }
}
