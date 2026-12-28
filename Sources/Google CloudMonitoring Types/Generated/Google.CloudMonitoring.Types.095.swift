public import Coder
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RowCountTest: Hashable, Sendable, JSON.Coded {
        public var comparison: Google.CloudMonitoring.RowCountTest.Comparison?
        public var threshold: Coder::Coder.Text<Int64>?

        public init(comparison: Google.CloudMonitoring.RowCountTest.Comparison? = nil, threshold: Coder::Coder.Text<Int64>? = nil) {
            self.comparison = comparison
            self.threshold = threshold
        }
    }
}

extension Google.CloudMonitoring.RowCountTest.Comparison {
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

extension Google.CloudMonitoring.RowCountTest {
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
