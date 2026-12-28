public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudEndpoints: Hashable, Sendable, JSON.Coded {
        public var service: String?

        public init(service: String? = nil) {
            self.service = service
        }
    }
}
