public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aggregation: Hashable, Sendable, JSON.Coded {
        @Named("alignmentPeriod")
        public var alignmentPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("crossSeriesReducer")
        public var crossSeriesReducer: Google.CloudMonitoring.Aggregation.CrossSeriesReducer?
        @Named("groupByFields")
        public var groupByFields: [String]?
        @Named("perSeriesAligner")
        public var perSeriesAligner: Google.CloudMonitoring.Aggregation.PerSeriesAligner?

        public init(
            alignmentPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            crossSeriesReducer: Google.CloudMonitoring.Aggregation.CrossSeriesReducer? = nil,
            groupByFields: [String]? = nil,
            perSeriesAligner: Google.CloudMonitoring.Aggregation.PerSeriesAligner? = nil
        ) {
            self.alignmentPeriod = alignmentPeriod
            self.crossSeriesReducer = crossSeriesReducer
            self.groupByFields = groupByFields
            self.perSeriesAligner = perSeriesAligner
        }
    }
}

extension Google.CloudMonitoring.Aggregation.CrossSeriesReducer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REDUCE_NONE": .reduceNone
            case "REDUCE_MEAN": .reduceMean
            case "REDUCE_MIN": .reduceMin
            case "REDUCE_MAX": .reduceMax
            case "REDUCE_SUM": .reduceSum
            case "REDUCE_STDDEV": .reduceStddev
            case "REDUCE_COUNT": .reduceCount
            case "REDUCE_COUNT_TRUE": .reduceCountTrue
            case "REDUCE_COUNT_FALSE": .reduceCountFalse
            case "REDUCE_FRACTION_TRUE": .reduceFractionTrue
            case "REDUCE_PERCENTILE_99": .reducePercentile99
            case "REDUCE_PERCENTILE_95": .reducePercentile95
            case "REDUCE_PERCENTILE_50": .reducePercentile50
            case "REDUCE_PERCENTILE_05": .reducePercentile05
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reduceNone: "REDUCE_NONE"
        case .reduceMean: "REDUCE_MEAN"
        case .reduceMin: "REDUCE_MIN"
        case .reduceMax: "REDUCE_MAX"
        case .reduceSum: "REDUCE_SUM"
        case .reduceStddev: "REDUCE_STDDEV"
        case .reduceCount: "REDUCE_COUNT"
        case .reduceCountTrue: "REDUCE_COUNT_TRUE"
        case .reduceCountFalse: "REDUCE_COUNT_FALSE"
        case .reduceFractionTrue: "REDUCE_FRACTION_TRUE"
        case .reducePercentile99: "REDUCE_PERCENTILE_99"
        case .reducePercentile95: "REDUCE_PERCENTILE_95"
        case .reducePercentile50: "REDUCE_PERCENTILE_50"
        case .reducePercentile05: "REDUCE_PERCENTILE_05"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.Aggregation.PerSeriesAligner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALIGN_NONE": .alignNone
            case "ALIGN_DELTA": .alignDelta
            case "ALIGN_RATE": .alignRate
            case "ALIGN_INTERPOLATE": .alignInterpolate
            case "ALIGN_NEXT_OLDER": .alignNextOlder
            case "ALIGN_MIN": .alignMin
            case "ALIGN_MAX": .alignMax
            case "ALIGN_MEAN": .alignMean
            case "ALIGN_COUNT": .alignCount
            case "ALIGN_SUM": .alignSum
            case "ALIGN_STDDEV": .alignStddev
            case "ALIGN_COUNT_TRUE": .alignCountTrue
            case "ALIGN_COUNT_FALSE": .alignCountFalse
            case "ALIGN_FRACTION_TRUE": .alignFractionTrue
            case "ALIGN_PERCENTILE_99": .alignPercentile99
            case "ALIGN_PERCENTILE_95": .alignPercentile95
            case "ALIGN_PERCENTILE_50": .alignPercentile50
            case "ALIGN_PERCENTILE_05": .alignPercentile05
            case "ALIGN_PERCENT_CHANGE": .alignPercentChange
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alignNone: "ALIGN_NONE"
        case .alignDelta: "ALIGN_DELTA"
        case .alignRate: "ALIGN_RATE"
        case .alignInterpolate: "ALIGN_INTERPOLATE"
        case .alignNextOlder: "ALIGN_NEXT_OLDER"
        case .alignMin: "ALIGN_MIN"
        case .alignMax: "ALIGN_MAX"
        case .alignMean: "ALIGN_MEAN"
        case .alignCount: "ALIGN_COUNT"
        case .alignSum: "ALIGN_SUM"
        case .alignStddev: "ALIGN_STDDEV"
        case .alignCountTrue: "ALIGN_COUNT_TRUE"
        case .alignCountFalse: "ALIGN_COUNT_FALSE"
        case .alignFractionTrue: "ALIGN_FRACTION_TRUE"
        case .alignPercentile99: "ALIGN_PERCENTILE_99"
        case .alignPercentile95: "ALIGN_PERCENTILE_95"
        case .alignPercentile50: "ALIGN_PERCENTILE_50"
        case .alignPercentile05: "ALIGN_PERCENTILE_05"
        case .alignPercentChange: "ALIGN_PERCENT_CHANGE"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.Aggregation {
    public enum CrossSeriesReducer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reduceNone
        case reduceMean
        case reduceMin
        case reduceMax
        case reduceSum
        case reduceStddev
        case reduceCount
        case reduceCountTrue
        case reduceCountFalse
        case reduceFractionTrue
        case reducePercentile99
        case reducePercentile95
        case reducePercentile50
        case reducePercentile05
        case other(String)
    }
}

extension Google.CloudMonitoring.Aggregation {
    public enum PerSeriesAligner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alignNone
        case alignDelta
        case alignRate
        case alignInterpolate
        case alignNextOlder
        case alignMin
        case alignMax
        case alignMean
        case alignCount
        case alignSum
        case alignStddev
        case alignCountTrue
        case alignCountFalse
        case alignFractionTrue
        case alignPercentile99
        case alignPercentile95
        case alignPercentile50
        case alignPercentile05
        case alignPercentChange
        case other(String)
    }
}
