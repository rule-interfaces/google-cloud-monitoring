public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_CloudMonitoring_Types
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleCloudMonitoringContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotificationChannels: NotificationChannels.Interface, Sendable {
        public protocol Interface {
            func getVerificationCode(
                projectId: String,
                notificationChannelId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.GetVerificationCodeQuery,
                _ request: GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.GetVerificationCode
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.GetNotificationChannelVerificationCodeResponse
            func sendVerificationCode(projectId: String, notificationChannelId: String, _ request: JSON) async throws(Google.CloudMonitoring.Failure)
            func verify(
                projectId: String,
                notificationChannelId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.VerifyQuery,
                _ request: GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Verify
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.NotificationChannel
            func list(
                projectId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.ListQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListNotificationChannelsResponse
            func create(
                projectId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.CreateQuery,
                _ request: GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Create
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.NotificationChannel
            func get(
                projectId: String,
                notificationChannelId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.GetQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.NotificationChannel
            func update(
                projectId: String,
                notificationChannelId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.UpdateQuery,
                _ request: GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Update
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.NotificationChannel
            func delete(
                projectId: String,
                notificationChannelId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.DeleteQuery
            ) async throws(Google.CloudMonitoring.Failure)
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels: HTTP.Interface {}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/projects"
        \.projectId
        "notificationChannels"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.ListQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/projects"
        \.projectId
        "notificationChannels"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Create.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/projects"
        \.projectId
        "notificationChannels"
        \.notificationChannelId
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.GetQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/projects"
        \.projectId
        "notificationChannels"
        \.notificationChannelId
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Update.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/projects"
        \.projectId
        "notificationChannels"
        \.notificationChannelId
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.DeleteQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.GetVerificationCode: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/projects"
        \.projectId
        "notificationChannels"
        HTTP.Segment.Value<String>(ending: ":getVerificationCode")
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.GetVerificationCodeQuery.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.GetVerificationCode.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.SendVerificationCode: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/projects"
        \.projectId
        "notificationChannels"
        HTTP.Segment.Value<String>(ending: ":sendVerificationCode")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Verify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/projects"
        \.projectId
        "notificationChannels"
        HTTP.Segment.Value<String>(ending: ":verify")
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.VerifyQuery.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Verify.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels {
    public enum Request {}
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, orderBy: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("creationRecord")
        public var creationRecord: Google.CloudMonitoring.MutationRecord?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var enabled: Bool?
        public var labels: [String: String]?
        @Named("mutationRecords")
        public var mutationRecords: [Google.CloudMonitoring.MutationRecord]?
        public var name: String?
        public var type: String?
        @Named("userLabels")
        public var userLabels: [String: String]?
        @Named("verificationStatus")
        public var verificationStatus: GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Create.VerificationStatus?

        public init(
            creationRecord: Google.CloudMonitoring.MutationRecord? = nil,
            description: String? = nil,
            displayName: String? = nil,
            enabled: Bool? = nil,
            labels: [String: String]? = nil,
            mutationRecords: [Google.CloudMonitoring.MutationRecord]? = nil,
            name: String? = nil,
            type: String? = nil,
            userLabels: [String: String]? = nil,
            verificationStatus: GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Create.VerificationStatus? = nil
        ) {
            self.creationRecord = creationRecord
            self.description = description
            self.displayName = displayName
            self.enabled = enabled
            self.labels = labels
            self.mutationRecords = mutationRecords
            self.name = name
            self.type = type
            self.userLabels = userLabels
            self.verificationStatus = verificationStatus
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("creationRecord")
        public var creationRecord: Google.CloudMonitoring.MutationRecord?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var enabled: Bool?
        public var labels: [String: String]?
        @Named("mutationRecords")
        public var mutationRecords: [Google.CloudMonitoring.MutationRecord]?
        public var name: String?
        public var type: String?
        @Named("userLabels")
        public var userLabels: [String: String]?
        @Named("verificationStatus")
        public var verificationStatus: GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Update.VerificationStatus?

        public init(
            creationRecord: Google.CloudMonitoring.MutationRecord? = nil,
            description: String? = nil,
            displayName: String? = nil,
            enabled: Bool? = nil,
            labels: [String: String]? = nil,
            mutationRecords: [Google.CloudMonitoring.MutationRecord]? = nil,
            name: String? = nil,
            type: String? = nil,
            userLabels: [String: String]? = nil,
            verificationStatus: GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Update.VerificationStatus? = nil
        ) {
            self.creationRecord = creationRecord
            self.description = description
            self.displayName = displayName
            self.enabled = enabled
            self.labels = labels
            self.mutationRecords = mutationRecords
            self.name = name
            self.type = type
            self.userLabels = userLabels
            self.verificationStatus = verificationStatus
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetVerificationCodeQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetVerificationCode: Hashable, Sendable, JSON.Coded {
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.expireTime = expireTime
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct VerifyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verify: Hashable, Sendable, JSON.Coded {
        public var code: String

        public init(code: String) {
            self.code = code
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Create.VerificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VERIFICATION_STATUS_UNSPECIFIED": .verificationStatusUnspecified
            case "UNVERIFIED": .unverified
            case "VERIFIED": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verificationStatusUnspecified: "VERIFICATION_STATUS_UNSPECIFIED"
        case .unverified: "UNVERIFIED"
        case .verified: "VERIFIED"
        case .other(let value): value
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Create {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verificationStatusUnspecified
        case unverified
        case verified
        case other(String)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Update.VerificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VERIFICATION_STATUS_UNSPECIFIED": .verificationStatusUnspecified
            case "UNVERIFIED": .unverified
            case "VERIFIED": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verificationStatusUnspecified: "VERIFICATION_STATUS_UNSPECIFIED"
        case .unverified: "UNVERIFIED"
        case .verified: "VERIFIED"
        case .other(let value): value
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.NotificationChannels.Request.Update {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verificationStatusUnspecified
        case unverified
        case verified
        case other(String)
    }
}
