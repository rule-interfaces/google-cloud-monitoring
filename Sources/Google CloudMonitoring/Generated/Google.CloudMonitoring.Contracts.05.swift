public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_CloudMonitoring_Types
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleCloudMonitoringContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AlertPolicies: AlertPolicies.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.ListQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListAlertPoliciesResponse
            func create(
                projectId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.CreateQuery,
                _ request: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Create
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.AlertPolicy
            func get(
                projectId: String,
                alertPolicyId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.GetQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.AlertPolicy
            func update(
                projectId: String,
                alertPolicyId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.UpdateQuery,
                _ request: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Update
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.AlertPolicy
            func delete(projectId: String, alertPolicyId: String) async throws(Google.CloudMonitoring.Failure)
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies: HTTP.Interface {}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/projects"
        \.projectId
        "alertPolicies"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.ListQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/projects"
        \.projectId
        "alertPolicies"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Create.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/projects"
        \.projectId
        "alertPolicies"
        \.alertPolicyId
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.GetQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/projects"
        \.projectId
        "alertPolicies"
        \.alertPolicyId
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Update.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/projects"
        \.projectId
        "alertPolicies"
        \.alertPolicyId
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies {
    public enum Request {}
}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request {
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

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("alertStrategy")
        public var alertStrategy: Google.CloudMonitoring.AlertStrategy?
        public var combiner: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Create.Combiner?
        public var conditions: [Google.CloudMonitoring.Condition]?
        @Named("creationRecord")
        public var creationRecord: Google.CloudMonitoring.MutationRecord?
        @Named("displayName")
        public var displayName: String?
        public var documentation: Google.CloudMonitoring.Documentation?
        public var enabled: Bool?
        @Named("mutationRecord")
        public var mutationRecord: Google.CloudMonitoring.MutationRecord?
        public var name: String?
        @Named("notificationChannels")
        public var notificationChannels: [String]?
        public var severity: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Create.Severity?
        @Named("userLabels")
        public var userLabels: [String: String]?
        public var validity: Google.CloudMonitoring.Status?

        public init(
            alertStrategy: Google.CloudMonitoring.AlertStrategy? = nil,
            combiner: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Create.Combiner? = nil,
            conditions: [Google.CloudMonitoring.Condition]? = nil,
            creationRecord: Google.CloudMonitoring.MutationRecord? = nil,
            displayName: String? = nil,
            documentation: Google.CloudMonitoring.Documentation? = nil,
            enabled: Bool? = nil,
            mutationRecord: Google.CloudMonitoring.MutationRecord? = nil,
            name: String? = nil,
            notificationChannels: [String]? = nil,
            severity: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Create.Severity? = nil,
            userLabels: [String: String]? = nil,
            validity: Google.CloudMonitoring.Status? = nil
        ) {
            self.alertStrategy = alertStrategy
            self.combiner = combiner
            self.conditions = conditions
            self.creationRecord = creationRecord
            self.displayName = displayName
            self.documentation = documentation
            self.enabled = enabled
            self.mutationRecord = mutationRecord
            self.name = name
            self.notificationChannels = notificationChannels
            self.severity = severity
            self.userLabels = userLabels
            self.validity = validity
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request {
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

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("alertStrategy")
        public var alertStrategy: Google.CloudMonitoring.AlertStrategy?
        public var combiner: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Update.Combiner?
        public var conditions: [Google.CloudMonitoring.Condition]?
        @Named("creationRecord")
        public var creationRecord: Google.CloudMonitoring.MutationRecord?
        @Named("displayName")
        public var displayName: String?
        public var documentation: Google.CloudMonitoring.Documentation?
        public var enabled: Bool?
        @Named("mutationRecord")
        public var mutationRecord: Google.CloudMonitoring.MutationRecord?
        public var name: String?
        @Named("notificationChannels")
        public var notificationChannels: [String]?
        public var severity: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Update.Severity?
        @Named("userLabels")
        public var userLabels: [String: String]?
        public var validity: Google.CloudMonitoring.Status?

        public init(
            alertStrategy: Google.CloudMonitoring.AlertStrategy? = nil,
            combiner: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Update.Combiner? = nil,
            conditions: [Google.CloudMonitoring.Condition]? = nil,
            creationRecord: Google.CloudMonitoring.MutationRecord? = nil,
            displayName: String? = nil,
            documentation: Google.CloudMonitoring.Documentation? = nil,
            enabled: Bool? = nil,
            mutationRecord: Google.CloudMonitoring.MutationRecord? = nil,
            name: String? = nil,
            notificationChannels: [String]? = nil,
            severity: GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Update.Severity? = nil,
            userLabels: [String: String]? = nil,
            validity: Google.CloudMonitoring.Status? = nil
        ) {
            self.alertStrategy = alertStrategy
            self.combiner = combiner
            self.conditions = conditions
            self.creationRecord = creationRecord
            self.displayName = displayName
            self.documentation = documentation
            self.enabled = enabled
            self.mutationRecord = mutationRecord
            self.name = name
            self.notificationChannels = notificationChannels
            self.severity = severity
            self.userLabels = userLabels
            self.validity = validity
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Create.Combiner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMBINE_UNSPECIFIED": .combineUnspecified
            case "AND": .and
            case "OR": .or
            case "AND_WITH_MATCHING_RESOURCE": .andWithMatchingResource
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .combineUnspecified: "COMBINE_UNSPECIFIED"
        case .and: "AND"
        case .or: "OR"
        case .andWithMatchingResource: "AND_WITH_MATCHING_RESOURCE"
        case .other(let value): value
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Create.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SEVERITY_UNSPECIFIED": .severityUnspecified
            case "CRITICAL": .critical
            case "ERROR": .error
            case "WARNING": .warning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .severityUnspecified: "SEVERITY_UNSPECIFIED"
        case .critical: "CRITICAL"
        case .error: "ERROR"
        case .warning: "WARNING"
        case .other(let value): value
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Create {
    public enum Combiner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case combineUnspecified
        case and
        case or
        case andWithMatchingResource
        case other(String)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Create {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case severityUnspecified
        case critical
        case error
        case warning
        case other(String)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Update.Combiner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMBINE_UNSPECIFIED": .combineUnspecified
            case "AND": .and
            case "OR": .or
            case "AND_WITH_MATCHING_RESOURCE": .andWithMatchingResource
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .combineUnspecified: "COMBINE_UNSPECIFIED"
        case .and: "AND"
        case .or: "OR"
        case .andWithMatchingResource: "AND_WITH_MATCHING_RESOURCE"
        case .other(let value): value
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Update.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SEVERITY_UNSPECIFIED": .severityUnspecified
            case "CRITICAL": .critical
            case "ERROR": .error
            case "WARNING": .warning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .severityUnspecified: "SEVERITY_UNSPECIFIED"
        case .critical: "CRITICAL"
        case .error: "ERROR"
        case .warning: "WARNING"
        case .other(let value): value
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Update {
    public enum Combiner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case combineUnspecified
        case and
        case or
        case andWithMatchingResource
        case other(String)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.AlertPolicies.Request.Update {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case severityUnspecified
        case critical
        case error
        case warning
        case other(String)
    }
}
