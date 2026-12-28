import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationChannelDescriptor: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var labels: [Google.CloudMonitoring.LabelDescriptor]?
        @Named("launchStage")
        public var launchStage: Google.CloudMonitoring.NotificationChannelDescriptor.LaunchStage?
        public var name: String?
        @Named("supportedTiers")
        public var supportedTiers: [Google.CloudMonitoring.NotificationChannelDescriptor.SupportedTiers]?
        public var type: String?

        public init(
            description: String? = nil,
            displayName: String? = nil,
            labels: [Google.CloudMonitoring.LabelDescriptor]? = nil,
            launchStage: Google.CloudMonitoring.NotificationChannelDescriptor.LaunchStage? = nil,
            name: String? = nil,
            supportedTiers: [Google.CloudMonitoring.NotificationChannelDescriptor.SupportedTiers]? = nil,
            type: String? = nil
        ) {
            self.description = description
            self.displayName = displayName
            self.labels = labels
            self.launchStage = launchStage
            self.name = name
            self.supportedTiers = supportedTiers
            self.type = type
        }
    }
}

extension Google.CloudMonitoring.NotificationChannelDescriptor.LaunchStage {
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

extension Google.CloudMonitoring.NotificationChannelDescriptor.SupportedTiers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERVICE_TIER_UNSPECIFIED": .serviceTierUnspecified
            case "SERVICE_TIER_BASIC": .serviceTierBasic
            case "SERVICE_TIER_PREMIUM": .serviceTierPremium
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serviceTierUnspecified: "SERVICE_TIER_UNSPECIFIED"
        case .serviceTierBasic: "SERVICE_TIER_BASIC"
        case .serviceTierPremium: "SERVICE_TIER_PREMIUM"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.NotificationChannelDescriptor {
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

extension Google.CloudMonitoring.NotificationChannelDescriptor {
    public enum SupportedTiers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serviceTierUnspecified
        case serviceTierBasic
        case serviceTierPremium
        case other(String)
    }
}
