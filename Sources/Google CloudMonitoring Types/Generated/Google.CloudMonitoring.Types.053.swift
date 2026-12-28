import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GkeWorkload: Hashable, Sendable, JSON.Coded {
        @Named("clusterName")
        public var clusterName: String?
        public var location: String?
        @Named("namespaceName")
        public var namespaceName: String?
        @Named("projectId")
        public var projectId: String?
        @Named("topLevelControllerName")
        public var topLevelControllerName: String?
        @Named("topLevelControllerType")
        public var topLevelControllerType: String?

        public init(
            clusterName: String? = nil,
            location: String? = nil,
            namespaceName: String? = nil,
            projectId: String? = nil,
            topLevelControllerName: String? = nil,
            topLevelControllerType: String? = nil
        ) {
            self.clusterName = clusterName
            self.location = location
            self.namespaceName = namespaceName
            self.projectId = projectId
            self.topLevelControllerName = topLevelControllerName
            self.topLevelControllerType = topLevelControllerType
        }
    }
}
