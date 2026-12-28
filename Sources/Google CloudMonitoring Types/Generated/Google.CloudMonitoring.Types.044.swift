public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceLevelObjective: Hashable, Sendable, JSON.Coded {
        @Named("calendarPeriod")
        public var calendarPeriod: Google.CloudMonitoring.ServiceLevelObjective.CalendarPeriod?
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
            calendarPeriod: Google.CloudMonitoring.ServiceLevelObjective.CalendarPeriod? = nil,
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

extension Google.CloudMonitoring.ServiceLevelObjective.CalendarPeriod {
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

extension Google.CloudMonitoring.ServiceLevelObjective {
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
