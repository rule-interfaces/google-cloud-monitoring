import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternalChecker: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        @Named("gcpZone")
        public var gcpZone: String?
        public var name: String?
        public var network: String?
        @Named("peerProjectId")
        public var peerProjectId: String?
        public var state: Google.CloudMonitoring.InternalChecker.State?

        public init(
            displayName: String? = nil,
            gcpZone: String? = nil,
            name: String? = nil,
            network: String? = nil,
            peerProjectId: String? = nil,
            state: Google.CloudMonitoring.InternalChecker.State? = nil
        ) {
            self.displayName = displayName
            self.gcpZone = gcpZone
            self.name = name
            self.network = network
            self.peerProjectId = peerProjectId
            self.state = state
        }
    }
}

extension Google.CloudMonitoring.InternalChecker.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNSPECIFIED": .unspecified
            case "CREATING": .creating
            case "RUNNING": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unspecified: "UNSPECIFIED"
        case .creating: "CREATING"
        case .running: "RUNNING"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.InternalChecker {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unspecified
        case creating
        case running
        case other(String)
    }
}
