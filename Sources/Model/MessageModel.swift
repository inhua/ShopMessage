// MessageModel.swift - 消息数据模型（属于 ShopMessage 组件）
import Foundation

public enum MessageType {
    case order
    case promotion
    case system
}

public struct MessageModel {
    public let id: String
    public let title: String
    public let content: String
    public let time: String
    public var isRead: Bool
    public let type: MessageType

    public init(id: String, title: String, content: String, time: String, isRead: Bool, type: MessageType) {
        self.id = id
        self.title = title
        self.content = content
        self.time = time
        self.isRead = isRead
        self.type = type
    }
}
