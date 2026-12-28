public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitoredResource: Hashable, Sendable, JSON.Coded {
        public var labels: [String: String]?
        public var type: String?

        public init(labels: [String: String]? = nil, type: String? = nil) {
            self.labels = labels
            self.type = type
        }
    }
}
