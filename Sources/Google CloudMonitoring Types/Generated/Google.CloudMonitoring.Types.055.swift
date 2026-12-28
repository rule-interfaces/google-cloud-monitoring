import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MeshIstio: Hashable, Sendable, JSON.Coded {
        @Named("meshUid")
        public var meshUid: String?
        @Named("serviceName")
        public var serviceName: String?
        @Named("serviceNamespace")
        public var serviceNamespace: String?

        public init(meshUid: String? = nil, serviceName: String? = nil, serviceNamespace: String? = nil) {
            self.meshUid = meshUid
            self.serviceName = serviceName
            self.serviceNamespace = serviceNamespace
        }
    }
}
