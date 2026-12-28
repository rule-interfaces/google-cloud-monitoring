import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListGroupMembersResponse: Hashable, Sendable, JSON.Coded {
        public var members: [Google.CloudMonitoring.MonitoredResource]?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("totalSize")
        public var totalSize: Int32?

        public init(members: [Google.CloudMonitoring.MonitoredResource]? = nil, nextPageToken: String? = nil, totalSize: Int32? = nil) {
            self.members = members
            self.nextPageToken = nextPageToken
            self.totalSize = totalSize
        }
    }
}
