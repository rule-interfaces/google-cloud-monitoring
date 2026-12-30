import Google_CloudMonitoring
import Testing

@Suite struct `Google.CloudMonitoring.Values Tests` {

    @Test(arguments: ["3.5s", "-3.5s", "1.000000001s"])
    func `a duration is made, written and read with the package's one import`(text: String) throws {
        let period = Coder.Text<Google.ProtocolBuffers.Duration>(text: text)
        #expect(period.value != nil)
        let check = Google.CloudMonitoring.UptimeCheckConfig(period: period)
        let again = try Google.CloudMonitoring.UptimeCheckConfig.coder.parse(json: try Google.CloudMonitoring.UptimeCheckConfig.coder.json(check))
        #expect(again.period?.text == text)
        #expect(again.period?.value == period.value)
    }

    @Test
    func `a mask of two paths is made and sent`() throws {
        let mask = try #require(Google.ProtocolBuffers.FieldMask(jsonPaths: ["displayName", "userLabels"]))
        let text = try Coder.Text(mask).text
        #expect(text == "displayName,userLabels")
        #expect(Coder.Text<Google.ProtocolBuffers.FieldMask>(text: text).value == mask)
    }
}
