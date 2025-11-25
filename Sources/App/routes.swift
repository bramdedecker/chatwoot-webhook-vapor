import Vapor

func routes(_ app: Application) throws {

    app.get { req async in
        "Chatwoot Webhook OK"
    }

    app.post("webhook", "chatwoot") { req async throws in
        let payload = try req.content.decode(ChatwootWebhook.self)
        req.logger.info("Webhook ontvangen van Chatwoot: \(payload)")
        return ["status": "ok"]

        // Doe hier wat jij wilt:
        // - push melding
        // - opslaan in DB
        // - realtime naar je app sturen met WebSockets
        // - Telegram / Discord / Slack forward

        return HTTPStatus.ok
    }
}
