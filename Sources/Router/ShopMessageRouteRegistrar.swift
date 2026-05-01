// ShopMessageRouteRegistrar.swift - ShopMessage 路由自注册
import ShopRouter

public final class ShopMessageRouteRegistrar: NSObject, MTRouteRegistrable {
    override public class func initialize() {
        super.initialize()
        guard self === ShopMessageRouteRegistrar.self else { return }
        registerRoutes()
    }

    public static func registerRoutes() {
        MTRouter.shared.register(RouterPath.Message.main) { _ in MessageViewController() }
    }
}
