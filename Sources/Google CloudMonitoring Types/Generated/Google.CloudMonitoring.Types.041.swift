import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCollectdTimeSeriesResponse: Hashable, Sendable, JSON.Coded {
        @Named("payloadErrors")
        public var payloadErrors: [Google.CloudMonitoring.CollectdPayloadError]?
        public var summary: Google.CloudMonitoring.CreateTimeSeriesSummary?

        public init(payloadErrors: [Google.CloudMonitoring.CollectdPayloadError]? = nil, summary: Google.CloudMonitoring.CreateTimeSeriesSummary? = nil) {
            self.payloadErrors = payloadErrors
            self.summary = summary
        }
    }
}
