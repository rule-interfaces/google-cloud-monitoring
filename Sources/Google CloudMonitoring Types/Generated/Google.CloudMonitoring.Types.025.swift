import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSnoozesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var snoozes: [Google.CloudMonitoring.Snooze]?

        public init(nextPageToken: String? = nil, snoozes: [Google.CloudMonitoring.Snooze]? = nil) {
            self.nextPageToken = nextPageToken
            self.snoozes = snoozes
        }
    }
}
