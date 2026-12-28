public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UptimeCheckConfig: Hashable, Sendable, JSON.Coded {
        @Named("checkerType")
        public var checkerType: Google.CloudMonitoring.UptimeCheckConfig.CheckerType?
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
        public var selectedRegions: [Google.CloudMonitoring.UptimeCheckConfig.SelectedRegions]?
        @Named("syntheticMonitor")
        public var syntheticMonitor: Google.CloudMonitoring.SyntheticMonitorTarget?
        @Named("tcpCheck")
        public var tcpCheck: Google.CloudMonitoring.TcpCheck?
        public var timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("userLabels")
        public var userLabels: [String: String]?

        public init(
            checkerType: Google.CloudMonitoring.UptimeCheckConfig.CheckerType? = nil,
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
            selectedRegions: [Google.CloudMonitoring.UptimeCheckConfig.SelectedRegions]? = nil,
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

extension Google.CloudMonitoring.UptimeCheckConfig.CheckerType {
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

extension Google.CloudMonitoring.UptimeCheckConfig.SelectedRegions {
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

extension Google.CloudMonitoring.UptimeCheckConfig {
    public enum CheckerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checkerTypeUnspecified
        case staticIpCheckers
        case vpcCheckers
        case other(String)
    }
}

extension Google.CloudMonitoring.UptimeCheckConfig {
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
