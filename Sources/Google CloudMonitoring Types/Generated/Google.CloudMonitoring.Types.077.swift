public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BasicAuthentication: Hashable, Sendable, JSON.Coded {
        public var password: String?
        public var username: String?

        public init(password: String? = nil, username: String? = nil) {
            self.password = password
            self.username = username
        }
    }
}
