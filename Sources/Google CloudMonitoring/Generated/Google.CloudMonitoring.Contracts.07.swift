public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_CloudMonitoring_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension GoogleCloudMonitoringContracts.API.Projects.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                groupId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.Groups.Members.Request.ListQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListGroupMembersResponse
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Groups.Members: HTTP.Interface {}

extension GoogleCloudMonitoringContracts.API.Projects.Groups.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/projects"
        \.projectId
        "groups"
        \.groupId
        "members"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.Groups.Members.Request.ListQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.Groups.Members {
    public enum Request {}
}

extension GoogleCloudMonitoringContracts.API.Projects.Groups.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("interval.endTime")
        public var intervalEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("interval.startTime")
        public var intervalStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(
            filter: String? = nil,
            intervalEndTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            intervalStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            fields: String? = nil
        ) {
            self.filter = filter
            self.intervalEndTime = intervalEndTime
            self.intervalStartTime = intervalStartTime
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}
