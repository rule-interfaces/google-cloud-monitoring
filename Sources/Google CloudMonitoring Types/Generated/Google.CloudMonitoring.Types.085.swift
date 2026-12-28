public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BasicSli: Hashable, Sendable, JSON.Coded {
        public var availability: JSON?
        public var latency: Google.CloudMonitoring.LatencyCriteria?
        public var location: [String]?
        public var method: [String]?
        public var version: [String]?

        public init(availability: JSON? = nil, latency: Google.CloudMonitoring.LatencyCriteria? = nil, location: [String]? = nil, method: [String]? = nil, version: [String]? = nil) {
            self.availability = availability
            self.latency = latency
            self.location = location
            self.method = method
            self.version = version
        }
    }
}
