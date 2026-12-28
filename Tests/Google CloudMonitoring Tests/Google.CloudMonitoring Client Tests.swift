#if HTTPClient
    import Byte
    import Google_CloudMonitoring
    import Google_CloudMonitoring_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Google.CloudMonitoring Client Tests` {}

    extension `Google.CloudMonitoring Client Tests` {
        @Test
        func `writing a point is one request with its method, address, token and body`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: "{}".utf8.map(Byte.init(bitPattern:)))
            }
            let access = try IETF.RFC.`6750`.Bearer(token: "invented")
            let client = try Google.CloudMonitoring.client(access: access, over: network)

            try await Google.CloudMonitoring.Path(Google.CloudMonitoring.API(over: client)).project("p").timeSeries
                .create(timeSeries: [.init(points: [.init(value: .init(int64Value: .init(42)))])])

            #expect(asked.withLock { $0.count } == 1)
            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == "https://monitoring.googleapis.com/v3/projects/p/timeSeries")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer invented"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"timeSeries":[{"points":[{"value":{"int64Value":"42"}}]}]}"#
            )
        }
    }
#endif
