import Vapor
import App

public func app(_ env: Environment) throws -> Application {
    let app = Application(env)
    try configure(app)
    return app
}

try app(.detect()).run()
