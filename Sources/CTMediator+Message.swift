// CTMediator+Message.swift - ShopMessage 组件的 CTMediator 扩展（通过 Target-Action 调用，无直接业务依赖）
import UIKit
import ShopMediator

public extension CTMediator {

    func messageViewController() -> UIViewController? {
        return performTarget("Message", action: "viewController", params: nil) as? UIViewController
    }
}
