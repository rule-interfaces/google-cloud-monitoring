import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListGroupsResponse: Hashable, Sendable, JSON.Coded {
        public var group: [Google.CloudMonitoring.Group]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(group: [Google.CloudMonitoring.Group]? = nil, nextPageToken: String? = nil) {
            self.group = group
            self.nextPageToken = nextPageToken
        }
    }
}
