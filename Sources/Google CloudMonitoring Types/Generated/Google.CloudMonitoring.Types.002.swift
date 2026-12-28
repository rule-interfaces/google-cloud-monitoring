import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAlertPoliciesResponse: Hashable, Sendable, JSON.Coded {
        @Named("alertPolicies")
        public var alertPolicies: [Google.CloudMonitoring.AlertPolicy]?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("totalSize")
        public var totalSize: Int32?

        public init(alertPolicies: [Google.CloudMonitoring.AlertPolicy]? = nil, nextPageToken: String? = nil, totalSize: Int32? = nil) {
            self.alertPolicies = alertPolicies
            self.nextPageToken = nextPageToken
            self.totalSize = totalSize
        }
    }
}
