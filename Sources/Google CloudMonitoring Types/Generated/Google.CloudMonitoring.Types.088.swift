import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UptimeCheckIp: Hashable, Sendable, JSON.Coded {
        @Named("ipAddress")
        public var ipAddress: String?
        public var location: String?
        public var region: Google.CloudMonitoring.UptimeCheckIp.Region?

        public init(ipAddress: String? = nil, location: String? = nil, region: Google.CloudMonitoring.UptimeCheckIp.Region? = nil) {
            self.ipAddress = ipAddress
            self.location = location
            self.region = region
        }
    }
}

extension Google.CloudMonitoring.UptimeCheckIp.Region {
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

extension Google.CloudMonitoring.UptimeCheckIp {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
