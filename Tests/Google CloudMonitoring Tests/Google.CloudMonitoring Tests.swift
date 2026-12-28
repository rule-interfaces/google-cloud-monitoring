import Byte
import Google_CloudMonitoring
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Synchronization
import Testing

@Suite struct `Google.CloudMonitoring Tests` {}

extension `Google.CloudMonitoring Tests` {
    static func answering(_ body: String) -> Google.CloudMonitoring.Path {
        Google.CloudMonitoring.Path(
            Google.CloudMonitoring.API(sending: { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `a listed time series keeps its kind, times and values`() async throws {
        let monitoring = Self.answering(
            """
            {"timeSeries": [{"metric": {"type": "custom.googleapis.com/queue/depth", "labels": {"queue": "a"}},
                             "resource": {"type": "global", "labels": {"project_id": "p"}},
                             "metricKind": "GAUGE", "valueType": "INT64",
                             "points": [{"interval": {"startTime": "2026-12-28T10:00:00Z", "endTime": "2026-12-28T10:00:00Z"},
                                         "value": {"int64Value": "9007199254740993"}}]}],
             "nextPageToken": "next"}
            """
        )
        let reply = try await monitoring.project("p").timeSeries.list(filter: #"metric.type="custom.googleapis.com/queue/depth""#)
        let series = try #require(reply.timeSeries?.first)
        #expect(reply.nextPageToken == "next")
        #expect(series.metricKind == .gauge)
        #expect(series.metric?.labels == ["queue": "a"])
        #expect(series.points?.first?.interval?.endTime?.value != nil)
        #expect(series.points?.first?.value?.int64Value?.value == 9_007_199_254_740_993)
    }

    @Test
    func `a metric's name keeps its slashes in the address`() async throws {
        // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
        let asked = Mutex<[Swift.String?]>([])
        let monitoring = Google.CloudMonitoring.Path(
            Google.CloudMonitoring.API(sending: { request in
                asked.withLock { $0.append(request.target.reference) }
                return HTTP.Router.Response(status: .ok, headers: [], content: "{}".utf8.map(Byte.init(bitPattern:)))
            })
        )

        _ = try await monitoring.project("p").metricDescriptor("custom.googleapis.com/queue/depth").get()

        #expect(asked.withLock { $0 } == ["/v3/projects/p/metricDescriptors/custom.googleapis.com/queue/depth"])
    }

    @Test
    func `a delete that Google answers with an empty object gives nothing back`() async throws {
        await #expect(throws: Never.self) {
            try await Self.answering("{}").project("p").group("g").delete()
        }
    }
}
