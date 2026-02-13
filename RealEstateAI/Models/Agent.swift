import Foundation

struct Agent: Identifiable {
    let id: UUID
    var name: String
    var age: Int
    var location: String
    var companyName: String
    var email: String
    var phone: String
    var chatAutomationEnabled: Bool
    var callAutomationEnabled: Bool
    var connectedApps: [ConnectedApp]

    struct ConnectedApp: Identifiable, Hashable {
        let id: UUID
        var name: String
        var isConnected: Bool
        var iconName: String

        static let availableApps: [ConnectedApp] = [
            ConnectedApp(id: UUID(), name: "WhatsApp", isConnected: false, iconName: "message.fill"),
            ConnectedApp(id: UUID(), name: "Messages", isConnected: false, iconName: "bubble.left.fill"),
            ConnectedApp(id: UUID(), name: "Phone", isConnected: false, iconName: "phone.fill"),
            ConnectedApp(id: UUID(), name: "CRM", isConnected: false, iconName: "building.2.fill")
        ]
    }

    static let empty = Agent(
        id: UUID(),
        name: "",
        age: 0,
        location: "",
        companyName: "",
        email: "",
        phone: "",
        chatAutomationEnabled: true,
        callAutomationEnabled: true,
        connectedApps: ConnectedApp.availableApps
    )
}
