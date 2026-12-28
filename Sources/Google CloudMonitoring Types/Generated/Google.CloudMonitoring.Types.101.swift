public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectdValueError: Hashable, Sendable, JSON.Coded {
        public var error: Google.CloudMonitoring.Status?
        public var index: Int32?

        public init(error: Google.CloudMonitoring.Status? = nil, index: Int32? = nil) {
            self.error = error
            self.index = index
        }
    }
}
