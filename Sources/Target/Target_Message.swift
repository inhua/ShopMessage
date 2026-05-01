// Target_Message.swift - 消息组件对外暴露的 Target-Action 入口
import UIKit

@objc(Target_Message)
public class Target_Message: NSObject {

    @objc public func action_viewController(_ params: [String: Any]?) -> UIViewController {
        return MessageViewController()
    }
}
