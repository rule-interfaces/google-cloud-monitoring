public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Criteria: Hashable, Sendable, JSON.Coded {
        public var filter: String?
        public var policies: [String]?

        public init(filter: String? = nil, policies: [String]? = nil) {
            self.filter = filter
            self.policies = policies
        }
    }
}
