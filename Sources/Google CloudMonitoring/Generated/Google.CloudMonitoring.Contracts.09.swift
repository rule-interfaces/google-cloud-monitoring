import Coder_Macros
public import Form
public import Form_Macros
public import Google_CloudMonitoring_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleCloudMonitoringContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MetricDescriptors: MetricDescriptors.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.ListQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListMetricDescriptorsResponse
            func create(
                projectId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.CreateQuery,
                _ request: GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.MetricDescriptor
            func get(
                projectId: String,
                name: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.GetQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.MetricDescriptor
            func delete(projectId: String, name: String) async throws(Google.CloudMonitoring.Failure)
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors: HTTP.Interface {}

extension GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/projects"
        \.projectId
        "metricDescriptors"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.ListQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/projects"
        \.projectId
        "metricDescriptors"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/projects"
        \.projectId
        "metricDescriptors"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.GetQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/projects"
        \.projectId
        "metricDescriptors"
        HTTP.Segments.Reserved<String>()
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors {
    public enum Request {}
}

extension GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("activeOnly")
        public var activeOnly: Bool?
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(activeOnly: Bool? = nil, filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.activeOnly = activeOnly
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var labels: [Google.CloudMonitoring.LabelDescriptor]?
        @Named("launchStage")
        public var launchStage: GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create.LaunchStage?
        public var metadata: Google.CloudMonitoring.MetricDescriptorMetadata?
        @Named("metricKind")
        public var metricKind: GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create.MetricKind?
        @Named("monitoredResourceTypes")
        public var monitoredResourceTypes: [String]?
        public var name: String?
        public var type: String?
        public var unit: String?
        @Named("valueType")
        public var valueType: GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create.ValueType?

        public init(
            description: String? = nil,
            displayName: String? = nil,
            labels: [Google.CloudMonitoring.LabelDescriptor]? = nil,
            launchStage: GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create.LaunchStage? = nil,
            metadata: Google.CloudMonitoring.MetricDescriptorMetadata? = nil,
            metricKind: GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create.MetricKind? = nil,
            monitoredResourceTypes: [String]? = nil,
            name: String? = nil,
            type: String? = nil,
            unit: String? = nil,
            valueType: GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create.ValueType? = nil
        ) {
            self.description = description
            self.displayName = displayName
            self.labels = labels
            self.launchStage = launchStage
            self.metadata = metadata
            self.metricKind = metricKind
            self.monitoredResourceTypes = monitoredResourceTypes
            self.name = name
            self.type = type
            self.unit = unit
            self.valueType = valueType
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create.LaunchStage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LAUNCH_STAGE_UNSPECIFIED": .launchStageUnspecified
            case "UNIMPLEMENTED": .unimplemented
            case "PRELAUNCH": .prelaunch
            case "EARLY_ACCESS": .earlyAccess
            case "ALPHA": .alpha
            case "BETA": .beta
            case "GA": .ga
            case "DEPRECATED": .deprecated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .launchStageUnspecified: "LAUNCH_STAGE_UNSPECIFIED"
        case .unimplemented: "UNIMPLEMENTED"
        case .prelaunch: "PRELAUNCH"
        case .earlyAccess: "EARLY_ACCESS"
        case .alpha: "ALPHA"
        case .beta: "BETA"
        case .ga: "GA"
        case .deprecated: "DEPRECATED"
        case .other(let value): value
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create.MetricKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "METRIC_KIND_UNSPECIFIED": .metricKindUnspecified
            case "GAUGE": .gauge
            case "DELTA": .delta
            case "CUMULATIVE": .cumulative
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metricKindUnspecified: "METRIC_KIND_UNSPECIFIED"
        case .gauge: "GAUGE"
        case .delta: "DELTA"
        case .cumulative: "CUMULATIVE"
        case .other(let value): value
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create.ValueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VALUE_TYPE_UNSPECIFIED": .valueTypeUnspecified
            case "BOOL": .bool
            case "INT64": .int64
            case "DOUBLE": .double
            case "STRING": .string
            case "DISTRIBUTION": .distribution
            case "MONEY": .money
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valueTypeUnspecified: "VALUE_TYPE_UNSPECIFIED"
        case .bool: "BOOL"
        case .int64: "INT64"
        case .double: "DOUBLE"
        case .string: "STRING"
        case .distribution: "DISTRIBUTION"
        case .money: "MONEY"
        case .other(let value): value
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create {
    public enum LaunchStage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case launchStageUnspecified
        case unimplemented
        case prelaunch
        case earlyAccess
        case alpha
        case beta
        case ga
        case deprecated
        case other(String)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create {
    public enum MetricKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metricKindUnspecified
        case gauge
        case delta
        case cumulative
        case other(String)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.MetricDescriptors.Request.Create {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valueTypeUnspecified
        case bool
        case int64
        case double
        case string
        case distribution
        case money
        case other(String)
    }
}
