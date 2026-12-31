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
    public struct UptimeCheckConfigs: UptimeCheckConfigs.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.ListQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListUptimeCheckConfigsResponse
            func create(
                projectId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.CreateQuery,
                _ request: GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Create
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.UptimeCheckConfig
            func get(
                projectId: String,
                uptimeCheckConfigId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.GetQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.UptimeCheckConfig
            func update(
                projectId: String,
                uptimeCheckConfigId: String,
                _ query: GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.UpdateQuery,
                _ request: GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Update
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.UptimeCheckConfig
            func delete(projectId: String, uptimeCheckConfigId: String) async throws(Google.CloudMonitoring.Failure)
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs: HTTP.Interface {}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/projects"
        \.projectId
        "uptimeCheckConfigs"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.ListQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/projects"
        \.projectId
        "uptimeCheckConfigs"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Create.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/projects"
        \.projectId
        "uptimeCheckConfigs"
        \.uptimeCheckConfigId
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.GetQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/projects"
        \.projectId
        "uptimeCheckConfigs"
        \.uptimeCheckConfigId
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Update.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/projects"
        \.projectId
        "uptimeCheckConfigs"
        \.uptimeCheckConfigId
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs {
    public enum Request {}
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("checkerType")
        public var checkerType: GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Create.CheckerType?
        @Named("contentMatchers")
        public var contentMatchers: [Google.CloudMonitoring.ContentMatcher]?
        public var disabled: Bool?
        @Named("displayName")
        public var displayName: String?
        @Named("httpCheck")
        public var httpCheck: Google.CloudMonitoring.HttpCheck?
        @Named("internalCheckers")
        public var internalCheckers: [Google.CloudMonitoring.InternalChecker]?
        @Named("isInternal")
        public var isInternal: Bool?
        @Named("logCheckFailures")
        public var logCheckFailures: Bool?
        @Named("monitoredResource")
        public var monitoredResource: Google.CloudMonitoring.MonitoredResource?
        public var name: String?
        public var period: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("resourceGroup")
        public var resourceGroup: Google.CloudMonitoring.ResourceGroup?
        @Named("selectedRegions")
        public var selectedRegions: [GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Create.SelectedRegions]?
        @Named("syntheticMonitor")
        public var syntheticMonitor: Google.CloudMonitoring.SyntheticMonitorTarget?
        @Named("tcpCheck")
        public var tcpCheck: Google.CloudMonitoring.TcpCheck?
        public var timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("userLabels")
        public var userLabels: [String: String]?

        public init(
            checkerType: GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Create.CheckerType? = nil,
            contentMatchers: [Google.CloudMonitoring.ContentMatcher]? = nil,
            disabled: Bool? = nil,
            displayName: String? = nil,
            httpCheck: Google.CloudMonitoring.HttpCheck? = nil,
            internalCheckers: [Google.CloudMonitoring.InternalChecker]? = nil,
            isInternal: Bool? = nil,
            logCheckFailures: Bool? = nil,
            monitoredResource: Google.CloudMonitoring.MonitoredResource? = nil,
            name: String? = nil,
            period: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            resourceGroup: Google.CloudMonitoring.ResourceGroup? = nil,
            selectedRegions: [GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Create.SelectedRegions]? = nil,
            syntheticMonitor: Google.CloudMonitoring.SyntheticMonitorTarget? = nil,
            tcpCheck: Google.CloudMonitoring.TcpCheck? = nil,
            timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            userLabels: [String: String]? = nil
        ) {
            self.checkerType = checkerType
            self.contentMatchers = contentMatchers
            self.disabled = disabled
            self.displayName = displayName
            self.httpCheck = httpCheck
            self.internalCheckers = internalCheckers
            self.isInternal = isInternal
            self.logCheckFailures = logCheckFailures
            self.monitoredResource = monitoredResource
            self.name = name
            self.period = period
            self.resourceGroup = resourceGroup
            self.selectedRegions = selectedRegions
            self.syntheticMonitor = syntheticMonitor
            self.tcpCheck = tcpCheck
            self.timeout = timeout
            self.userLabels = userLabels
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request {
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

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("checkerType")
        public var checkerType: GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Update.CheckerType?
        @Named("contentMatchers")
        public var contentMatchers: [Google.CloudMonitoring.ContentMatcher]?
        public var disabled: Bool?
        @Named("displayName")
        public var displayName: String?
        @Named("httpCheck")
        public var httpCheck: Google.CloudMonitoring.HttpCheck?
        @Named("internalCheckers")
        public var internalCheckers: [Google.CloudMonitoring.InternalChecker]?
        @Named("isInternal")
        public var isInternal: Bool?
        @Named("logCheckFailures")
        public var logCheckFailures: Bool?
        @Named("monitoredResource")
        public var monitoredResource: Google.CloudMonitoring.MonitoredResource?
        public var name: String?
        public var period: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("resourceGroup")
        public var resourceGroup: Google.CloudMonitoring.ResourceGroup?
        @Named("selectedRegions")
        public var selectedRegions: [GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Update.SelectedRegions]?
        @Named("syntheticMonitor")
        public var syntheticMonitor: Google.CloudMonitoring.SyntheticMonitorTarget?
        @Named("tcpCheck")
        public var tcpCheck: Google.CloudMonitoring.TcpCheck?
        public var timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("userLabels")
        public var userLabels: [String: String]?

        public init(
            checkerType: GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Update.CheckerType? = nil,
            contentMatchers: [Google.CloudMonitoring.ContentMatcher]? = nil,
            disabled: Bool? = nil,
            displayName: String? = nil,
            httpCheck: Google.CloudMonitoring.HttpCheck? = nil,
            internalCheckers: [Google.CloudMonitoring.InternalChecker]? = nil,
            isInternal: Bool? = nil,
            logCheckFailures: Bool? = nil,
            monitoredResource: Google.CloudMonitoring.MonitoredResource? = nil,
            name: String? = nil,
            period: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            resourceGroup: Google.CloudMonitoring.ResourceGroup? = nil,
            selectedRegions: [GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Update.SelectedRegions]? = nil,
            syntheticMonitor: Google.CloudMonitoring.SyntheticMonitorTarget? = nil,
            tcpCheck: Google.CloudMonitoring.TcpCheck? = nil,
            timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            userLabels: [String: String]? = nil
        ) {
            self.checkerType = checkerType
            self.contentMatchers = contentMatchers
            self.disabled = disabled
            self.displayName = displayName
            self.httpCheck = httpCheck
            self.internalCheckers = internalCheckers
            self.isInternal = isInternal
            self.logCheckFailures = logCheckFailures
            self.monitoredResource = monitoredResource
            self.name = name
            self.period = period
            self.resourceGroup = resourceGroup
            self.selectedRegions = selectedRegions
            self.syntheticMonitor = syntheticMonitor
            self.tcpCheck = tcpCheck
            self.timeout = timeout
            self.userLabels = userLabels
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Create.CheckerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHECKER_TYPE_UNSPECIFIED": .checkerTypeUnspecified
            case "STATIC_IP_CHECKERS": .staticIpCheckers
            case "VPC_CHECKERS": .vpcCheckers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checkerTypeUnspecified: "CHECKER_TYPE_UNSPECIFIED"
        case .staticIpCheckers: "STATIC_IP_CHECKERS"
        case .vpcCheckers: "VPC_CHECKERS"
        case .other(let value): value
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Create.SelectedRegions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REGION_UNSPECIFIED": .regionUnspecified
            case "USA": .usa
            case "EUROPE": .europe
            case "SOUTH_AMERICA": .southAmerica
            case "ASIA_PACIFIC": .asiaPacific
            case "USA_OREGON": .usaOregon
            case "USA_IOWA": .usaIowa
            case "USA_VIRGINIA": .usaVirginia
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .regionUnspecified: "REGION_UNSPECIFIED"
        case .usa: "USA"
        case .europe: "EUROPE"
        case .southAmerica: "SOUTH_AMERICA"
        case .asiaPacific: "ASIA_PACIFIC"
        case .usaOregon: "USA_OREGON"
        case .usaIowa: "USA_IOWA"
        case .usaVirginia: "USA_VIRGINIA"
        case .other(let value): value
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Create {
    public enum CheckerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checkerTypeUnspecified
        case staticIpCheckers
        case vpcCheckers
        case other(String)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Create {
    public enum SelectedRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regionUnspecified
        case usa
        case europe
        case southAmerica
        case asiaPacific
        case usaOregon
        case usaIowa
        case usaVirginia
        case other(String)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Update.CheckerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHECKER_TYPE_UNSPECIFIED": .checkerTypeUnspecified
            case "STATIC_IP_CHECKERS": .staticIpCheckers
            case "VPC_CHECKERS": .vpcCheckers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checkerTypeUnspecified: "CHECKER_TYPE_UNSPECIFIED"
        case .staticIpCheckers: "STATIC_IP_CHECKERS"
        case .vpcCheckers: "VPC_CHECKERS"
        case .other(let value): value
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Update.SelectedRegions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REGION_UNSPECIFIED": .regionUnspecified
            case "USA": .usa
            case "EUROPE": .europe
            case "SOUTH_AMERICA": .southAmerica
            case "ASIA_PACIFIC": .asiaPacific
            case "USA_OREGON": .usaOregon
            case "USA_IOWA": .usaIowa
            case "USA_VIRGINIA": .usaVirginia
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .regionUnspecified: "REGION_UNSPECIFIED"
        case .usa: "USA"
        case .europe: "EUROPE"
        case .southAmerica: "SOUTH_AMERICA"
        case .asiaPacific: "ASIA_PACIFIC"
        case .usaOregon: "USA_OREGON"
        case .usaIowa: "USA_IOWA"
        case .usaVirginia: "USA_VIRGINIA"
        case .other(let value): value
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Update {
    public enum CheckerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checkerTypeUnspecified
        case staticIpCheckers
        case vpcCheckers
        case other(String)
    }
}

extension GoogleCloudMonitoringContracts.API.Projects.UptimeCheckConfigs.Request.Update {
    public enum SelectedRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regionUnspecified
        case usa
        case europe
        case southAmerica
        case asiaPacific
        case usaOregon
        case usaIowa
        case usaVirginia
        case other(String)
    }
}
