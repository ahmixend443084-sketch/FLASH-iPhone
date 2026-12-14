
import UIKit

final class KeyboardViewController: UIInputViewController {

    private let rootStack = UIStackView()
    private var isNumberPad = false

    private let backgroundColorHex = UIColor(
        red: 0.96, green: 0.96, blue: 0.98, alpha: 1
    )

    private let sendColor = UIColor(
        red: 0.42, green: 0.20, blue: 0.88, alpha: 1
    )

    private let secondaryKeyColor = UIColor(
        white: 0.84, alpha: 1
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = backgroundColorHex
        buildKeyboard()
    }

    private func buildKeyboard() {
        rootStack.arrangedSubviews.forEach { item in
            rootStack.removeArrangedSubview(item)
            item.removeFromSuperview()
        }

        view.subviews.forEach { item in
            if item !== rootStack {
                item.removeFromSuperview()
            }
        }

        rootStack.axis = .vertical
        rootStack.spacing = 7
        rootStack.distribution = .fillEqually
        rootStack.translatesAutoresizingMaskIntoConstraints = false

        if rootStack.superview == nil {
            view.addSubview(rootStack)

            NSLayoutConstraint.activate([
                rootStack.leadingAnchor.constraint(
                    equalTo: view.leadingAnchor, constant: 5
                ),
                rootStack.trailingAnchor.constraint(
                    equalTo: view.trailingAnchor, constant: -5
                ),
                rootStack.topAnchor.constraint(
                    equalTo: view.topAnchor, constant: 7
                ),
                rootStack.bottomAnchor.constraint(
                    equalTo: view.bottomAnchor, constant: -7
                )
            ])
        }

        if isNumberPad {
            buildNumberPad()
        } else {
            buildLetters()
        }
    }

    private func makeKey(
        _ title: String,
        color: UIColor = .white,
        textColor: UIColor = .darkGray,
        action: @escaping () -> Void
    ) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)

        let isSend = title == "SEND"
        button.titleLabel?.font = .systemFont(
            ofSize: isSend ? 17 : 20,
            weight: isSend ? .bold : .regular
        )

        button.setTitleColor(textColor, for: .normal)
        button.backgroundColor = color
        button.layer.cornerRadius = 6
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOpacity = 0.08
        button.layer.shadowRadius = 1
        button.layer.shadowOffset = CGSize(width: 0, height: 1)

        button.addAction(
            UIAction { _ in action() },
            for: .touchUpInside
        )

        return button
    }

    private func addRow(
        _ buttons: [UIButton],
        heights: CGFloat = 42
    ) {
        let row = UIStackView(arrangedSubviews: buttons)
        row.axis = .horizontal
        row.spacing = 5
        row.distribution = .fillEqually
        row.heightAnchor.constraint(
            equalToConstant: heights
        ).isActive = true

        rootStack.addArrangedSubview(row)
    }

    private func buildLetters() {
        let firstRow = "qwertyuiop".map { String($0) }
        let secondRow = "asdfghjkl".map { String($0) }
        let thirdRow = "zxcvbnm".map { String($0) }

        let rows: [[String]] = [
            firstRow,
            secondRow,
            thirdRow
        ]

        for (index, letters) in rows.enumerated() {
            var buttons: [UIButton] = []

            if index == 2 {
                let shift = makeKey(
                    "⇧", color: secondaryKeyColor
                ) {
                    // Shift is a visual placeholder for now.
                }
                buttons.append(shift)
            }

            for letter in letters {
                let key = makeKey(letter) {
                    self.textDocumentProxy.insertText(letter)
                }
                buttons.append(key)
            }

            if index == 2 {
                let delete = makeKey(
                    "⌫", color: secondaryKeyColor
                ) {
                    self.textDocumentProxy.deleteBackward()
                }
                buttons.append(delete)
            }

            addRow(buttons, heights: 43)
        }

        let switchKey = makeKey(
            "123", color: secondaryKeyColor
        ) {
            self.isNumberPad = true
            self.buildKeyboard()
        }

        let spaceKey = makeKey("space") {
            self.textDocumentProxy.insertText(" ")
        }

        let sendKey = makeKey(
            "SEND", color: sendColor, textColor: .white
        ) {
            self.textDocumentProxy.insertText("\n")
        }

        addRow(
            [switchKey, spaceKey, sendKey],
            heights: 45
        )
    }

    private func buildNumberPad() {
        let content = UIStackView()
        content.axis = .horizontal
        content.spacing = 6
        content.distribution = .fillEqually

        let left = UIStackView()
        left.axis = .vertical
        left.spacing = 5
        left.distribution = .fillEqually

        let numberRows: [[String]] = [
            ["1", "2", "3"],
            ["4", "5", "6"],
            ["7", "8", "9"]
        ]

        for numbers in numberRows {
            let row = UIStackView()
            row.axis = .horizontal
            row.spacing = 5
            row.distribution = .fillEqually

            for number in numbers {
                let key = makeKey(number) {
                    self.textDocumentProxy.insertText(number)
                }
                row.addArrangedSubview(key)
            }

            left.addArrangedSubview(row)
        }

        let bottom = UIStackView()
        bottom.axis = .horizontal
        bottom.spacing = 5
        bottom.distribution = .fillEqually

        let abcKey = makeKey(
            "ABC", color: secondaryKeyColor
        ) {
            self.isNumberPad = false
            self.buildKeyboard()
        }

        let zeroKey = makeKey("0") {
            self.textDocumentProxy.insertText("0")
        }

        let spaceKey = makeKey("space") {
            self.textDocumentProxy.insertText(" ")
        }

        bottom.addArrangedSubview(abcKey)
        bottom.addArrangedSubview(zeroKey)
        bottom.addArrangedSubview(spaceKey)

        left.addArrangedSubview(bottom)
        content.addArrangedSubview(left)

        let right = UIStackView()
        right.axis = .vertical
        right.spacing = 5
        right.distribution = .fillEqually

        let deleteKey = makeKey(
            "⌫", color: secondaryKeyColor
        ) {
            self.textDocumentProxy.deleteBackward()
        }

        right.addArrangedSubview(deleteKey)

        let sendKey = makeKey(
            "SEND", color: sendColor, textColor: .white
        ) {
            self.textDocumentProxy.insertText("\n")
        }

        right.addArrangedSubview(sendKey)
        content.addArrangedSubview(right)

        rootStack.addArrangedSubview(content)
    }
}
