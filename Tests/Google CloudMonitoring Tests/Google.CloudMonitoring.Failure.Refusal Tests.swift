import Byte
import Google_CloudMonitoring
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Google.CloudMonitoring.Failure.Refusal Tests` {}

extension `Google.CloudMonitoring.Failure.Refusal Tests` {
    static func answering(_ status: HTTP.Status, _ body: String) -> Google.CloudMonitoring.Path {
        Google.CloudMonitoring.Path(
            Google.CloudMonitoring.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `a refusal keeps Google's code, status, words and details`() async {
        let monitoring = Self.answering(
            .notFound,
            """
            {"error": {"code": 404, "message": "Snooze s does not exist", "status": "NOT_FOUND",
                       "details": [{"@type": "type.googleapis.com/google.rpc.ErrorInfo"}]}}
            """
        )
        await #expect {
            try await monitoring.project("p").group("g").delete()
        } throws: { error in
            guard case Google.CloudMonitoring.Failure.refused(.notFound, let explanation?) = error else { return false }
            return explanation.code == 404 && explanation.status == "NOT_FOUND"
                && explanation.message == "Snooze s does not exist" && explanation.details?.count == 1
        }
    }

    @Test
    func `a refusal that is no JSON keeps its status`() async {
        await #expect(throws: Google.CloudMonitoring.Failure.refused(.badGateway, nil)) {
            try await Self.answering(.badGateway, "<html>").project("p").group("g").delete()
        }
    }

    @Test
    func `a refusal is written as Google writes it and read back`() throws {
        let refusal = Google.CloudMonitoring.Failure.Refusal()
        let failure = Google.CloudMonitoring.Failure.refused(.conflict, .init(code: 409, message: "Exists.", status: "ALREADY_EXISTS"))
        var response = HTTP.Router.Response(status: .ok, headers: [], content: nil)
        try refusal.serialize(failure, into: &response)
        #expect(response.status == .conflict)
        #expect(try refusal.parse(&response) == failure)
    }
}
