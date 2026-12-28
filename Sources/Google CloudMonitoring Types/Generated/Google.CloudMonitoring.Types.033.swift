import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.CloudMonitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpCheck: Hashable, Sendable, JSON.Coded {
        @Named("acceptedResponseStatusCodes")
        public var acceptedResponseStatusCodes: [Google.CloudMonitoring.ResponseStatusCode]?
        @Named("authInfo")
        public var authInfo: Google.CloudMonitoring.BasicAuthentication?
        public var body: IETF.RFC.`4648`.Base64.Bytes?
        @Named("contentType")
        public var contentType: Google.CloudMonitoring.HttpCheck.ContentType?
        @Named("customContentType")
        public var customContentType: String?
        public var headers: [String: String]?
        @Named("maskHeaders")
        public var maskHeaders: Bool?
        public var path: String?
        @Named("pingConfig")
        public var pingConfig: Google.CloudMonitoring.PingConfig?
        public var port: Int32?
        @Named("requestMethod")
        public var requestMethod: Google.CloudMonitoring.HttpCheck.RequestMethod?
        @Named("serviceAgentAuthentication")
        public var serviceAgentAuthentication: Google.CloudMonitoring.ServiceAgentAuthentication?
        @Named("useSsl")
        public var useSsl: Bool?
        @Named("validateSsl")
        public var validateSsl: Bool?

        public init(
            acceptedResponseStatusCodes: [Google.CloudMonitoring.ResponseStatusCode]? = nil,
            authInfo: Google.CloudMonitoring.BasicAuthentication? = nil,
            body: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentType: Google.CloudMonitoring.HttpCheck.ContentType? = nil,
            customContentType: String? = nil,
            headers: [String: String]? = nil,
            maskHeaders: Bool? = nil,
            path: String? = nil,
            pingConfig: Google.CloudMonitoring.PingConfig? = nil,
            port: Int32? = nil,
            requestMethod: Google.CloudMonitoring.HttpCheck.RequestMethod? = nil,
            serviceAgentAuthentication: Google.CloudMonitoring.ServiceAgentAuthentication? = nil,
            useSsl: Bool? = nil,
            validateSsl: Bool? = nil
        ) {
            self.acceptedResponseStatusCodes = acceptedResponseStatusCodes
            self.authInfo = authInfo
            self.body = body
            self.contentType = contentType
            self.customContentType = customContentType
            self.headers = headers
            self.maskHeaders = maskHeaders
            self.path = path
            self.pingConfig = pingConfig
            self.port = port
            self.requestMethod = requestMethod
            self.serviceAgentAuthentication = serviceAgentAuthentication
            self.useSsl = useSsl
            self.validateSsl = validateSsl
        }
    }
}

extension Google.CloudMonitoring.HttpCheck.ContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "URL_ENCODED": .urlEncoded
            case "USER_PROVIDED": .userProvided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .urlEncoded: "URL_ENCODED"
        case .userProvided: "USER_PROVIDED"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.HttpCheck.RequestMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "METHOD_UNSPECIFIED": .methodUnspecified
            case "GET": .get
            case "POST": .post
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .methodUnspecified: "METHOD_UNSPECIFIED"
        case .get: "GET"
        case .post: "POST"
        case .other(let value): value
        }
    }
}

extension Google.CloudMonitoring.HttpCheck {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case urlEncoded
        case userProvided
        case other(String)
    }
}

extension Google.CloudMonitoring.HttpCheck {
    public enum RequestMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case methodUnspecified
        case get
        case post
        case other(String)
    }
}
