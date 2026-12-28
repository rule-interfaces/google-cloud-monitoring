public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricThreshold: Hashable, Sendable, JSON.Coded {
        public var aggregations: [Google.CloudMonitoring.Aggregation]?
        public var comparison: Google.CloudMonitoring.MetricThreshold.Comparison?
        @Named("denominatorAggregations")
        public var denominatorAggregations: [Google.CloudMonitoring.Aggregation]?
        @Named("denominatorFilter")
        public var denominatorFilter: String?
        public var duration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("evaluationMissingData")
        public var evaluationMissingData: Google.CloudMonitoring.MetricThreshold.EvaluationMissingData?
        public var filter: String?
        @Named("forecastOptions")
        public var forecastOptions: Google.CloudMonitoring.ForecastOptions?
        @Named("thresholdValue")
        public var thresholdValue: Double?
        public var trigger: Google.CloudMonitoring.Trigger?

        public init(
            aggregations: [Google.CloudMonitoring.Aggregation]? = nil,
            comparison: Google.CloudMonitoring.MetricThreshold.Comparison? = nil,
            denominatorAggregations: [Google.CloudMonitoring.Aggregation]? = nil,
            denominatorFilter: String? = nil,
            duration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            evaluationMissingData: Google.CloudMonitoring.MetricThreshold.EvaluationMissingData? = nil,
            filter: String? = nil,
            forecastOptions: Google.CloudMonitoring.ForecastOptions? = nil,
            thresholdValue: Double? = nil,
            trigger: Google.CloudMonitoring.Trigger? = nil
        ) {
            self.aggregations = aggregations
            self.comparison = comparison
            self.denominatorAggregations = denominatorAggregations
            self.denominatorFilter = denominatorFilter
            self.duration = duration
            self.evaluationMissingData = evaluationMissingData
            self.filter = filter
            self.forecastOptions = forecastOptions
            self.thresholdValue = thresholdValue
            self.trigger = trigger
        }
    }
}

extension Google.CloudMonitoring.MetricThreshold.Comparison {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPARISON_UNSPECIFIED": .comparisonUnspecified
            case "COMPARISON_GT": .comparisonGt
            case "COMPARISON_GE": .comparisonGe
            case "COMPARISON_LT": .comparisonLt
            case "COMPARISON_LE": .comparisonLe
            case "COMPARISON_EQ": .comparisonEq
            case "COMPARISON_NE": .comparisonNe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .comparisonUnspecified: "COMPARISON_UNSPECIFIED"
        case .comparisonGt: "COMPARISON_GT"
        case .comparisonGe: "COMPARISON_GE"
        case .comparisonLt: "COMPARISON_LT"
        case .comparisonLe: "COMPARISON_LE"
        case .comparisonEq: "COMPARISON_EQ"
        case .comparisonNe: "COMPARISON_NE"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.MetricThreshold.EvaluationMissingData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EVALUATION_MISSING_DATA_UNSPECIFIED": .evaluationMissingDataUnspecified
            case "EVALUATION_MISSING_DATA_INACTIVE": .evaluationMissingDataInactive
            case "EVALUATION_MISSING_DATA_ACTIVE": .evaluationMissingDataActive
            case "EVALUATION_MISSING_DATA_NO_OP": .evaluationMissingDataNoOp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .evaluationMissingDataUnspecified: "EVALUATION_MISSING_DATA_UNSPECIFIED"
        case .evaluationMissingDataInactive: "EVALUATION_MISSING_DATA_INACTIVE"
        case .evaluationMissingDataActive: "EVALUATION_MISSING_DATA_ACTIVE"
        case .evaluationMissingDataNoOp: "EVALUATION_MISSING_DATA_NO_OP"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.MetricThreshold {
    public enum Comparison: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comparisonUnspecified
        case comparisonGt
        case comparisonGe
        case comparisonLt
        case comparisonLe
        case comparisonEq
        case comparisonNe
        case other(String)
    }
}

extension Google.CloudMonitoring.MetricThreshold {
    public enum EvaluationMissingData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case evaluationMissingDataUnspecified
        case evaluationMissingDataInactive
        case evaluationMissingDataActive
        case evaluationMissingDataNoOp
        case other(String)
    }
}
