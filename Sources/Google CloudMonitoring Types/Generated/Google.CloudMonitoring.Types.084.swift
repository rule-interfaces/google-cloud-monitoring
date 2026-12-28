import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTimeSeriesSummary: Hashable, Sendable, JSON.Coded {
        public var errors: [Google.CloudMonitoring.ErrorCategory]?
        @Named("successPointCount")
        public var successPointCount: Int32?
        @Named("totalPointCount")
        public var totalPointCount: Int32?

        public init(errors: [Google.CloudMonitoring.ErrorCategory]? = nil, successPointCount: Int32? = nil, totalPointCount: Int32? = nil) {
            self.errors = errors
            self.successPointCount = successPointCount
            self.totalPointCount = totalPointCount
        }
    }
}
