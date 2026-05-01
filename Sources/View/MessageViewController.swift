// MessageViewController.swift - 消息页
import UIKit
import ShopBase

public class MessageViewController: BaseViewController {

    private let viewModel = MessageViewModel()
    private let tableView = UITableView(frame: .zero, style: .insetGrouped)

    override public func setupUI() {
        title = "消息"
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "全部已读", style: .plain,
                                                            target: self, action: #selector(markAllRead))
        tableView.register(MessageCell.self, forCellReuseIdentifier: MessageCell.reuseID)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 80

        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }

    override public func bindViewModel() {
        viewModel.onDataUpdated = { [weak self] in
            self?.tableView.reloadData()
            self?.updateBadge()
        }
        viewModel.loadMessages()
    }

    private func updateBadge() {
        let count = viewModel.unreadCount
        tabBarItem.badgeValue = count > 0 ? "\(count)" : nil
    }

    @objc private func markAllRead() {
        viewModel.markAllRead()
    }
}

extension MessageViewController: UITableViewDataSource, UITableViewDelegate {
    public func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.messages.count
    }

    public func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: MessageCell.reuseID, for: indexPath) as! MessageCell
        cell.configure(with: viewModel.messages[indexPath.row])
        return cell
    }

    public func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        viewModel.markAsRead(at: indexPath.row)
    }
}

// MARK: - MessageCell
public class MessageCell: UITableViewCell {
    public static let reuseID = "MessageCell"

    private let iconView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        iv.tintColor = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 1)
        iv.backgroundColor = UIColor(red: 1.0, green: 0.9, blue: 0.9, alpha: 1)
        iv.layer.cornerRadius = 22
        iv.clipsToBounds = true
        return iv
    }()

    private let titleLabel: UILabel = {
        let l = UILabel()
        l.font = .boldSystemFont(ofSize: 15)
        return l
    }()

    private let contentLabel: UILabel = {
        let l = UILabel()
        l.font = .systemFont(ofSize: 13)
        l.textColor = .gray
        l.numberOfLines = 2
        return l
    }()

    private let timeLabel: UILabel = {
        let l = UILabel()
        l.font = .systemFont(ofSize: 11)
        l.textColor = .lightGray
        return l
    }()

    private let unreadDot: UIView = {
        let v = UIView()
        v.backgroundColor = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 1)
        v.layer.cornerRadius = 5
        return v
    }()

    override public init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        [iconView, titleLabel, contentLabel, timeLabel, unreadDot].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }
        NSLayoutConstraint.activate([
            iconView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            iconView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            iconView.widthAnchor.constraint(equalToConstant: 44),
            iconView.heightAnchor.constraint(equalToConstant: 44),

            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            titleLabel.leadingAnchor.constraint(equalTo: iconView.trailingAnchor, constant: 12),
            titleLabel.trailingAnchor.constraint(equalTo: timeLabel.leadingAnchor, constant: -8),

            timeLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            timeLabel.centerYAnchor.constraint(equalTo: titleLabel.centerYAnchor),

            contentLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
            contentLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            contentLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            contentLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),

            unreadDot.topAnchor.constraint(equalTo: iconView.topAnchor),
            unreadDot.trailingAnchor.constraint(equalTo: iconView.trailingAnchor),
            unreadDot.widthAnchor.constraint(equalToConstant: 10),
            unreadDot.heightAnchor.constraint(equalToConstant: 10)
        ])
    }

    required init?(coder: NSCoder) { fatalError() }

    public func configure(with message: MessageModel) {
        titleLabel.text = message.title
        contentLabel.text = message.content
        timeLabel.text = message.time
        unreadDot.isHidden = message.isRead
        titleLabel.textColor = message.isRead ? .gray : .label

        switch message.type {
        case .order:     iconView.image = UIImage(systemName: "shippingbox")
        case .promotion: iconView.image = UIImage(systemName: "tag")
        case .system:    iconView.image = UIImage(systemName: "bell")
        }
    }
}
