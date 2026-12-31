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

extension GoogleCloudMonitoringContracts.API.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceLevelObjectives: ServiceLevelObjectives.Interface, Sendable {
        public protocol Interface {
            func list(
                parentType: String,
                parentId: String,
                serviceId: String,
                _ query: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.ListQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ListServiceLevelObjectivesResponse
            func create(
                parentType: String,
                parentId: String,
                serviceId: String,
                _ query: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.CreateQuery,
                _ request: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Create
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ServiceLevelObjective
            func get(
                parentType: String,
                parentId: String,
                serviceId: String,
                serviceLevelObjectiveId: String,
                _ query: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.GetQuery
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ServiceLevelObjective
            func update(
                parentType: String,
                parentId: String,
                serviceId: String,
                serviceLevelObjectiveId: String,
                _ query: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.UpdateQuery,
                _ request: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Update
            ) async throws(Google.CloudMonitoring.Failure) -> Google.CloudMonitoring.ServiceLevelObjective
            func delete(parentType: String, parentId: String, serviceId: String, serviceLevelObjectiveId: String) async throws(Google.CloudMonitoring.Failure)
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives: HTTP.Interface {}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.parentType
        \.parentId
        "services"
        \.serviceId
        "serviceLevelObjectives"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.ListQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3"
        \.parentType
        \.parentId
        "services"
        \.serviceId
        "serviceLevelObjectives"
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Create.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3"
        \.parentType
        \.parentId
        "services"
        \.serviceId
        "serviceLevelObjectives"
        \.serviceLevelObjectiveId
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.GetQuery.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3"
        \.parentType
        \.parentId
        "services"
        \.serviceId
        "serviceLevelObjectives"
        \.serviceLevelObjectiveId
        HTTP.Query.form(GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Update.self)
    }
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3"
        \.parentType
        \.parentId
        "services"
        \.serviceId
        "serviceLevelObjectives"
        \.serviceLevelObjectiveId
    }
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives {
    public enum Request {}
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var view: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.ListQuery.View?
        public var fields: String?

        public init(
            filter: String? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            view: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.ListQuery.View? = nil,
            fields: String? = nil
        ) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.view = view
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("serviceLevelObjectiveId")
        public var serviceLevelObjectiveId: String?
        public var fields: String?

        public init(serviceLevelObjectiveId: String? = nil, fields: String? = nil) {
            self.serviceLevelObjectiveId = serviceLevelObjectiveId
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("calendarPeriod")
        public var calendarPeriod: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Create.CalendarPeriod?
        @Named("displayName")
        public var displayName: String?
        public var goal: Double?
        public var name: String?
        @Named("rollingPeriod")
        public var rollingPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("serviceLevelIndicator")
        public var serviceLevelIndicator: Google.CloudMonitoring.ServiceLevelIndicator?
        @Named("userLabels")
        public var userLabels: [String: String]?

        public init(
            calendarPeriod: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Create.CalendarPeriod? = nil,
            displayName: String? = nil,
            goal: Double? = nil,
            name: String? = nil,
            rollingPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            serviceLevelIndicator: Google.CloudMonitoring.ServiceLevelIndicator? = nil,
            userLabels: [String: String]? = nil
        ) {
            self.calendarPeriod = calendarPeriod
            self.displayName = displayName
            self.goal = goal
            self.name = name
            self.rollingPeriod = rollingPeriod
            self.serviceLevelIndicator = serviceLevelIndicator
            self.userLabels = userLabels
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var view: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.GetQuery.View?
        public var fields: String?

        public init(view: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.GetQuery.View? = nil, fields: String? = nil) {
            self.view = view
            self.fields = fields
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request {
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

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("calendarPeriod")
        public var calendarPeriod: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Update.CalendarPeriod?
        @Named("displayName")
        public var displayName: String?
        public var goal: Double?
        public var name: String?
        @Named("rollingPeriod")
        public var rollingPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("serviceLevelIndicator")
        public var serviceLevelIndicator: Google.CloudMonitoring.ServiceLevelIndicator?
        @Named("userLabels")
        public var userLabels: [String: String]?

        public init(
            calendarPeriod: GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Update.CalendarPeriod? = nil,
            displayName: String? = nil,
            goal: Double? = nil,
            name: String? = nil,
            rollingPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            serviceLevelIndicator: Google.CloudMonitoring.ServiceLevelIndicator? = nil,
            userLabels: [String: String]? = nil
        ) {
            self.calendarPeriod = calendarPeriod
            self.displayName = displayName
            self.goal = goal
            self.name = name
            self.rollingPeriod = rollingPeriod
            self.serviceLevelIndicator = serviceLevelIndicator
            self.userLabels = userLabels
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.ListQuery.View {
    public var description: String { rawValue }
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.ListQuery {
    public enum View: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case viewUnspecified = "VIEW_UNSPECIFIED"
        case full = "FULL"
        case explicit = "EXPLICIT"
    }
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Create.CalendarPeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CALENDAR_PERIOD_UNSPECIFIED": .calendarPeriodUnspecified
            case "DAY": .day
            case "WEEK": .week
            case "FORTNIGHT": .fortnight
            case "MONTH": .month
            case "QUARTER": .quarter
            case "HALF": .half
            case "YEAR": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .calendarPeriodUnspecified: "CALENDAR_PERIOD_UNSPECIFIED"
        case .day: "DAY"
        case .week: "WEEK"
        case .fortnight: "FORTNIGHT"
        case .month: "MONTH"
        case .quarter: "QUARTER"
        case .half: "HALF"
        case .year: "YEAR"
        case .other(let value): value
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Create {
    public enum CalendarPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case calendarPeriodUnspecified
        case day
        case week
        case fortnight
        case month
        case quarter
        case half
        case year
        case other(String)
    }
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.GetQuery.View {
    public var description: String { rawValue }
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.GetQuery {
    public enum View: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case viewUnspecified = "VIEW_UNSPECIFIED"
        case full = "FULL"
        case explicit = "EXPLICIT"
    }
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Update.CalendarPeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CALENDAR_PERIOD_UNSPECIFIED": .calendarPeriodUnspecified
            case "DAY": .day
            case "WEEK": .week
            case "FORTNIGHT": .fortnight
            case "MONTH": .month
            case "QUARTER": .quarter
            case "HALF": .half
            case "YEAR": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .calendarPeriodUnspecified: "CALENDAR_PERIOD_UNSPECIFIED"
        case .day: "DAY"
        case .week: "WEEK"
        case .fortnight: "FORTNIGHT"
        case .month: "MONTH"
        case .quarter: "QUARTER"
        case .half: "HALF"
        case .year: "YEAR"
        case .other(let value): value
        }
    }
}

extension GoogleCloudMonitoringContracts.API.Services.ServiceLevelObjectives.Request.Update {
    public enum CalendarPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case calendarPeriodUnspecified
        case day
        case week
        case fortnight
        case month
        case quarter
        case half
        case year
        case other(String)
    }
}
