// ShopMessageRouteRegistrar.swift - ShopMessage 路由注册
import ShopRouter

public final class ShopMessageRouteRegistrar: NSObject, MTRouteRegistrable {
    public static func registerRoutes() {
        MTRouter.shared.register(RouterPath.Message.main) { _ in MessageViewController() }
    }
}
