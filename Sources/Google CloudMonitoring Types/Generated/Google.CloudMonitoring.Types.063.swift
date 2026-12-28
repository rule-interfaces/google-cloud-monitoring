public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitoringQueryLanguageCondition: Hashable, Sendable, JSON.Coded {
        public var duration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("evaluationMissingData")
        public var evaluationMissingData: Google.CloudMonitoring.MonitoringQueryLanguageCondition.EvaluationMissingData?
        public var query: String?
        public var trigger: Google.CloudMonitoring.Trigger?

        public init(
            duration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            evaluationMissingData: Google.CloudMonitoring.MonitoringQueryLanguageCondition.EvaluationMissingData? = nil,
            query: String? = nil,
            trigger: Google.CloudMonitoring.Trigger? = nil
        ) {
            self.duration = duration
            self.evaluationMissingData = evaluationMissingData
            self.query = query
            self.trigger = trigger
        }
    }
}

extension Google.CloudMonitoring.MonitoringQueryLanguageCondition.EvaluationMissingData {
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

extension Google.CloudMonitoring.MonitoringQueryLanguageCondition {
    public enum EvaluationMissingData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case evaluationMissingDataUnspecified
        case evaluationMissingDataInactive
        case evaluationMissingDataActive
        case evaluationMissingDataNoOp
        case other(String)
    }
}
