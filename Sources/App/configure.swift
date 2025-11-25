import Vapor

public func configure(_ app: Application) throws {

    // JSON encoder
    let encoder = JSONEncoder()
    encoder.keyEncodingStrategy = .convertToSnakeCase
    ContentConfiguration.global.use(encoder: encoder, for: .json)

    // JSON decoder
    let decoder = JSONDecoder()
    decoder.keyDecodingStrategy = .convertFromSnakeCase
    ContentConfiguration.global.use(decoder: decoder, for: .json)

    // Force IPv4 bind so Docker can reach Vapor
    app.http.server.configuration.address = .hostname("0.0.0.0", port: 8080)

    try routes(app)
}
