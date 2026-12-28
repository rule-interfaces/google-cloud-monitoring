public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrometheusQueryLanguageCondition: Hashable, Sendable, JSON.Coded {
        @Named("alertRule")
        public var alertRule: String?
        @Named("disableMetricValidation")
        public var disableMetricValidation: Bool?
        public var duration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("evaluationInterval")
        public var evaluationInterval: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        public var labels: [String: String]?
        public var query: String?
        @Named("ruleGroup")
        public var ruleGroup: String?

        public init(
            alertRule: String? = nil,
            disableMetricValidation: Bool? = nil,
            duration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            evaluationInterval: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            labels: [String: String]? = nil,
            query: String? = nil,
            ruleGroup: String? = nil
        ) {
            self.alertRule = alertRule
            self.disableMetricValidation = disableMetricValidation
            self.duration = duration
            self.evaluationInterval = evaluationInterval
            self.labels = labels
            self.query = query
            self.ruleGroup = ruleGroup
        }
    }
}
