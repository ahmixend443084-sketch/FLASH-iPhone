
import UIKit

final class KeyboardViewController: UIInputViewController {

    private let rootStack = UIStackView()
    private var isNumberPad = false
    private var isUppercase = false

    private let keyboardBackground = UIColor(
        red: 0.94, green: 0.94, blue: 0.96, alpha: 1
    )

    private let purple = UIColor(
        red: 0.42, green: 0.20, blue: 0.88, alpha: 1
    )

    private let secondaryKeyColor = UIColor(
        white: 0.84, alpha: 1
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = keyboardBackground
        buildKeyboard()
    }

    private func buildKeyboard() {
        rootStack.arrangedSubviews.forEach {
            rootStack.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }

        rootStack.axis = .vertical
        rootStack.spacing = 7
        rootStack.distribution = .fillEqually
        rootStack.translatesAutoresizingMaskIntoConstraints = false

        if rootStack.superview == nil {
            view.addSubview(rootStack)

            NSLayoutConstraint.activate([
                rootStack.leadingAnchor.constraint(
                    equalTo: view.leadingAnchor, constant: 4
                ),
                rootStack.trailingAnchor.constraint(
                    equalTo: view.trailingAnchor, constant: -4
                ),
                rootStack.topAnchor.constraint(
                    equalTo: view.topAnchor, constant: 6
                ),
                rootStack.bottomAnchor.constraint(
                    equalTo: view.bottomAnchor, constant: -6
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
        fontSize: CGFloat = 20,
        action: @escaping () -> Void
    ) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.setTitleColor(textColor, for: .normal)
        button.backgroundColor = color
        button.titleLabel?.font = .systemFont(
            ofSize: fontSize,
            weight: .regular
        )
        button.layer.cornerRadius = 6
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOpacity = 0.07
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
        height: CGFloat = 43
    ) {
        let row = UIStackView(arrangedSubviews: buttons)
        row.axis = .horizontal
        row.spacing = 4
        row.distribution = .fillEqually
        row.heightAnchor.constraint(
            equalToConstant: height
        ).isActive = true

        rootStack.addArrangedSubview(row)
    }

    private func buildLetters() {
        let firstRow = "qwertyuiop".map(String.init)
        let secondRow = "asdfghjkl".map(String.init)
        let thirdRow = "zxcvbnm".map(String.init)

        for letters in [firstRow, secondRow] {
            let keys = letters.map { letter in
                makeKey(displayLetter(letter)) {
                    self.textDocumentProxy.insertText(
                        self.actualLetter(letter)
                    )
                }
            }
            addRow(keys)
        }

        let shiftKey = makeKey(
            isUppercase ? "⬆︎" : "⇧",
            color: secondaryKeyColor
        ) {
            self.isUppercase.toggle()
            self.buildKeyboard()
        }

        let letterKeys = thirdRow.map { letter in
            makeKey(displayLetter(letter)) {
                self.textDocumentProxy.insertText(
                    self.actualLetter(letter)
                )
            }
        }

        let deleteKey = makeKey(
            "⌫",
            color: secondaryKeyColor
        ) {
            self.textDocumentProxy.deleteBackward()
        }

        addRow([shiftKey] + letterKeys + [deleteKey])

        let numberKey = makeKey(
            "123",
            color: secondaryKeyColor,
            fontSize: 16
        ) {
            self.isNumberPad = true
            self.buildKeyboard()
        }

        let spaceKey = makeKey(
            "English (US)",
            color: .white,
            fontSize: 14
        ) {
            self.textDocumentProxy.insertText(" ")
        }

        let returnKey = makeKey(
            "return",
            color: secondaryKeyColor,
            fontSize: 15
        ) {
            self.textDocumentProxy.insertText("\n")
        }

        addRow([numberKey, spaceKey, returnKey], height: 45)
    }

    private func buildNumberPad() {
        let rows: [[String]] = [
            ["1", "2", "3"],
            ["4", "5", "6"],
            ["7", "8", "9"]
        ]

        for numbers in rows {
            let keys = numbers.map { number in
                makeKey(number) {
                    self.textDocumentProxy.insertText(number)
                }
            }
            addRow(keys)
        }

        let abcKey = makeKey(
            "ABC",
            color: secondaryKeyColor,
            fontSize: 16
        ) {
            self.isNumberPad = false
            self.buildKeyboard()
        }

        let zeroKey = makeKey("0") {
            self.textDocumentProxy.insertText("0")
        }

        let deleteKey = makeKey(
            "⌫",
            color: secondaryKeyColor
        ) {
            self.textDocumentProxy.deleteBackward()
        }

        addRow([abcKey, zeroKey, deleteKey])

        let symbolsKey = makeKey(
            "#+=",
            color: secondaryKeyColor,
            fontSize: 16
        ) {
            // Symbol layout can be added later.
        }

        let spaceKey = makeKey(
            "space",
            fontSize: 15
        ) {
            self.textDocumentProxy.insertText(" ")
        }

        let returnKey = makeKey(
            "return",
            color: secondaryKeyColor,
            fontSize: 15
        ) {
            self.textDocumentProxy.insertText("\n")
        }

        addRow([symbolsKey, spaceKey, returnKey], height: 45)
    }

    private func displayLetter(_ letter: String) -> String {
        isUppercase ? letter.uppercased() : letter
    }

    private func actualLetter(_ letter: String) -> String {
        isUppercase ? letter.uppercased() : letter
    }
}
