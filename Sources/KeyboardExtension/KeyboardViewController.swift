
import UIKit

final class KeyboardViewController: UIInputViewController {

    private let rootStack = UIStackView()
    private let keysStack = UIStackView()
    private var isNumberPad = false

    private let backgroundColorHex = UIColor(
        red: 0.96, green: 0.96, blue: 0.98, alpha: 1
    )
    private let keyColor = UIColor.white
    private let sendColor = UIColor(
        red: 0.42, green: 0.20, blue: 0.88, alpha: 1
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = backgroundColorHex
        buildKeyboard()
    }

    private func buildKeyboard() {
        view.subviews.forEach { $0.removeFromSuperview() }

        rootStack = UIStackView()
        rootStack.axis = .vertical
        rootStack.spacing = 7
        rootStack.distribution = .fillEqually
        rootStack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(rootStack)

        NSLayoutConstraint.activate([
            rootStack.leadingAnchor.constraint(
                equalTo: view.leadingAnchor, constant: 5),
            rootStack.trailingAnchor.constraint(
                equalTo: view.trailingAnchor, constant: -5),
            rootStack.topAnchor.constraint(
                equalTo: view.topAnchor, constant: 7),
            rootStack.bottomAnchor.constraint(
                equalTo: view.bottomAnchor, constant: -7)
        ])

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
        button.titleLabel?.font = .systemFont(
            ofSize: title == "SEND" ? 17 : 20,
            weight: title == "SEND" ? .bold : .regular
        )
        button.setTitleColor(textColor, for: .normal)
        button.backgroundColor = color
        button.layer.cornerRadius = 6
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOpacity = 0.08
        button.layer.shadowRadius = 1
        button.layer.shadowOffset = CGSize(width: 0, height: 1)
        button.addAction(
            UIAction { _ in action() }, for: .touchUpInside
        )
        return button
    }

    private func addRow(_ buttons: [UIButton], heights: CGFloat = 42) {
        let row = UIStackView(arrangedSubviews: buttons)
        row.axis = .horizontal
        row.spacing = 5
        row.distribution = .fillEqually
        row.heightAnchor.constraint(equalToConstant: heights).isActive = true
        rootStack.addArrangedSubview(row)
    }

    private func buildLetters() {
        let rows = [
            Array("qwertyuiop").map(String.init),
            Array("asdfghjkl").map(String.init),
            Array("zxcvbnm").map(String.init)
        ]

        for (index, letters) in rows.enumerated() {
            var buttons: [UIButton] = []

            if index == 2 {
                buttons.append(makeKey("⇧", color: UIColor(white: 0.86, alpha: 1)) {
                    self.textDocumentProxy.insertText("")
                })
            }

            for letter in letters {
                buttons.append(makeKey(letter) {
                    self.textDocumentProxy.insertText(letter)
                })
            }

            if index == 2 {
                buttons.append(makeKey("⌫", color: UIColor(white: 0.86, alpha: 1)) {
                    self.textDocumentProxy.deleteBackward()
                })
            }

            addRow(buttons, heights: 43)
        }

        let switchKey = makeKey("123", color: UIColor(white: 0.84, alpha: 1)) {
            self.isNumberPad = true
            self.buildKeyboard()
        }

        let spaceKey = makeKey("space") {
            self.textDocumentProxy.insertText(" ")
        }

        let sendKey = makeKey("SEND", color: sendColor, textColor: .white) {
            self.textDocumentProxy.insertText("\n")
        }

        addRow([switchKey, spaceKey, sendKey], heights: 45)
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

        for numbers in [["1", "2", "3"], ["4", "5", "6"], ["7", "8", "9"]] {
            let row = UIStackView()
            row.axis = .horizontal
            row.spacing = 5
            row.distribution = .fillEqually

            for number in numbers {
                row.addArrangedSubview(makeKey(number) {
                    self.textDocumentProxy.insertText(number)
                })
            }
            left.addArrangedSubview(row)
        }

        let bottom = UIStackView()
        bottom.axis = .horizontal
        bottom.spacing = 5
        bottom.distribution = .fillEqually

        bottom.addArrangedSubview(makeKey("ABC", color: UIColor(white: 0.84, alpha: 1)) {
            self.isNumberPad = false
            self.buildKeyboard()
        })

        bottom.addArrangedSubview(makeKey("0") {
            self.textDocumentProxy.insertText("0")
        })

        bottom.addArrangedSubview(makeKey("space", color: .white) {
            self.textDocumentProxy.insertText(" ")
        })

        left.addArrangedSubview(bottom)
        content.addArrangedSubview(left)

        let right = UIStackView()
        right.axis = .vertical
        right.spacing = 5
        right.distribution = .fillEqually

        right.addArrangedSubview(makeKey("⌫", color: UIColor(white: 0.84, alpha: 1)) {
            self.textDocumentProxy.deleteBackward()
        })

        let send = makeKey("SEND", color: sendColor, textColor: .white) {
            self.textDocumentProxy.insertText("\n")
        }
        right.addArrangedSubview(send)

        content.addArrangedSubview(right)
        rootStack.addArrangedSubview(content)
    }
}
