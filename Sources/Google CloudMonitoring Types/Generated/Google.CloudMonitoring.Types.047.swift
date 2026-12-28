import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BasicService: Hashable, Sendable, JSON.Coded {
        @Named("serviceLabels")
        public var serviceLabels: [String: String]?
        @Named("serviceType")
        public var serviceType: String?

        public init(serviceLabels: [String: String]? = nil, serviceType: String? = nil) {
            self.serviceLabels = serviceLabels
            self.serviceType = serviceType
        }
    }
}
