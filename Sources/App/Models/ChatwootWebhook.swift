import Vapor

struct ChatwootWebhook: Content {
    let id: Int?
    let event: String?
    let account: Account?
    let conversation: Conversation?
    let message: ChatwootMessage?
}

struct Account: Content {
    let id: Int
    let name: String
}

struct Conversation: Content {
    let id: Int
    let inboxID: Int
    let contact: Contact?
}

struct Contact: Content {
    let id: Int?
    let name: String?
    let email: String?
}

struct ChatwootMessage: Content {
    let id: Int
    let content: String?
    let messageType: String?
    let contentType: String?
    let `private`: Bool?
}
