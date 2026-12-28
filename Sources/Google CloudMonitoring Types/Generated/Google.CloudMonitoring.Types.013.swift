import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var filter: String?
        @Named("isCluster")
        public var isCluster: Bool?
        public var name: String?
        @Named("parentName")
        public var parentName: String?

        public init(displayName: String? = nil, filter: String? = nil, isCluster: Bool? = nil, name: String? = nil, parentName: String? = nil) {
            self.displayName = displayName
            self.filter = filter
            self.isCluster = isCluster
            self.name = name
            self.parentName = parentName
        }
    }
}
