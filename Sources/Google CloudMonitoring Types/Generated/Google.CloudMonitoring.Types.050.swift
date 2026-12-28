import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterIstio: Hashable, Sendable, JSON.Coded {
        @Named("clusterName")
        public var clusterName: String?
        public var location: String?
        @Named("serviceName")
        public var serviceName: String?
        @Named("serviceNamespace")
        public var serviceNamespace: String?

        public init(clusterName: String? = nil, location: String? = nil, serviceName: String? = nil, serviceNamespace: String? = nil) {
            self.clusterName = clusterName
            self.location = location
            self.serviceName = serviceName
            self.serviceNamespace = serviceNamespace
        }
    }
}
