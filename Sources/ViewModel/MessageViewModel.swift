// MessageViewModel.swift
import Foundation

public class MessageViewModel {

    public var messages: [MessageModel] = []
    public var onDataUpdated: (() -> Void)?

    public var unreadCount: Int { messages.filter { !$0.isRead }.count }

    public init() {}

    public func loadMessages() {
        messages = [
            MessageModel(id: "1", title: "订单已发货", content: "您的订单已由顺丰快递发出，单号：SF1234567890", time: "10分钟前", isRead: false, type: .order),
            MessageModel(id: "2", title: "限时特惠来袭", content: "双11大促，全场5折起，快来抢购！", time: "1小时前", isRead: false, type: .promotion),
            MessageModel(id: "3", title: "系统通知", content: "您的账号已完成实名认证", time: "昨天", isRead: true, type: .system),
            MessageModel(id: "4", title: "订单已完成", content: "您的订单已确认收货，感谢您的购买", time: "3天前", isRead: true, type: .order),
            MessageModel(id: "5", title: "新品上架", content: "您关注的品牌有新品上架，快来看看", time: "1周前", isRead: true, type: .promotion)
        ]
        onDataUpdated?()
    }

    public func markAsRead(at index: Int) {
        guard index < messages.count else { return }
        messages[index].isRead = true
        onDataUpdated?()
    }

    public func markAllRead() {
        for i in messages.indices { messages[i].isRead = true }
        onDataUpdated?()
    }
}
