import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectdPayloadError: Hashable, Sendable, JSON.Coded {
        public var error: Google.CloudMonitoring.Status?
        public var index: Int32?
        @Named("valueErrors")
        public var valueErrors: [Google.CloudMonitoring.CollectdValueError]?

        public init(error: Google.CloudMonitoring.Status? = nil, index: Int32? = nil, valueErrors: [Google.CloudMonitoring.CollectdValueError]? = nil) {
            self.error = error
            self.index = index
            self.valueErrors = valueErrors
        }
    }
}
