public import JSON
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceAgentAuthentication: Hashable, Sendable, JSON.Coded {
        public var type: Google.CloudMonitoring.ServiceAgentAuthentication.TypeValue?

        public init(type: Google.CloudMonitoring.ServiceAgentAuthentication.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension Google.CloudMonitoring.ServiceAgentAuthentication.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERVICE_AGENT_AUTHENTICATION_TYPE_UNSPECIFIED": .serviceAgentAuthenticationTypeUnspecified
            case "OIDC_TOKEN": .oidcToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serviceAgentAuthenticationTypeUnspecified: "SERVICE_AGENT_AUTHENTICATION_TYPE_UNSPECIFIED"
        case .oidcToken: "OIDC_TOKEN"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.ServiceAgentAuthentication {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serviceAgentAuthenticationTypeUnspecified
        case oidcToken
        case other(String)
    }
}
