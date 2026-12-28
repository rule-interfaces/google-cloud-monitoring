import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GkeNamespace: Hashable, Sendable, JSON.Coded {
        @Named("clusterName")
        public var clusterName: String?
        public var location: String?
        @Named("namespaceName")
        public var namespaceName: String?
        @Named("projectId")
        public var projectId: String?

        public init(clusterName: String? = nil, location: String? = nil, namespaceName: String? = nil, projectId: String? = nil) {
            self.clusterName = clusterName
            self.location = location
            self.namespaceName = namespaceName
            self.projectId = projectId
        }
    }
}
