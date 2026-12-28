public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricDescriptorMetadata: Hashable, Sendable, JSON.Coded {
        @Named("ingestDelay")
        public var ingestDelay: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("launchStage")
        public var launchStage: Google.CloudMonitoring.MetricDescriptorMetadata.LaunchStage?
        @Named("samplePeriod")
        public var samplePeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("timeSeriesResourceHierarchyLevel")
        public var timeSeriesResourceHierarchyLevel: [Google.CloudMonitoring.MetricDescriptorMetadata.TimeSeriesResourceHierarchyLevel]?

        public init(
            ingestDelay: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            launchStage: Google.CloudMonitoring.MetricDescriptorMetadata.LaunchStage? = nil,
            samplePeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            timeSeriesResourceHierarchyLevel: [Google.CloudMonitoring.MetricDescriptorMetadata.TimeSeriesResourceHierarchyLevel]? = nil
        ) {
            self.ingestDelay = ingestDelay
            self.launchStage = launchStage
            self.samplePeriod = samplePeriod
            self.timeSeriesResourceHierarchyLevel = timeSeriesResourceHierarchyLevel
        }
    }
}

extension Google.CloudMonitoring.MetricDescriptorMetadata.LaunchStage {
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

extension Google.CloudMonitoring.MetricDescriptorMetadata.TimeSeriesResourceHierarchyLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TIME_SERIES_RESOURCE_HIERARCHY_LEVEL_UNSPECIFIED": .timeSeriesResourceHierarchyLevelUnspecified
            case "PROJECT": .project
            case "ORGANIZATION": .organization
            case "FOLDER": .folder
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .timeSeriesResourceHierarchyLevelUnspecified: "TIME_SERIES_RESOURCE_HIERARCHY_LEVEL_UNSPECIFIED"
        case .project: "PROJECT"
        case .organization: "ORGANIZATION"
        case .folder: "FOLDER"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.MetricDescriptorMetadata {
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

extension Google.CloudMonitoring.MetricDescriptorMetadata {
    public enum TimeSeriesResourceHierarchyLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeSeriesResourceHierarchyLevelUnspecified
        case project
        case organization
        case folder
        case other(String)
    }
}
