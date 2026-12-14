
import SwiftUI

struct ContentView: View {

    @State private var autoDropEnabled = false
    @State private var panelEnabled = true
    @State private var voiceInputEnabled = false
    @State private var delayMilliseconds = 50
    @State private var alphabetCount = 1
    @State private var showingPositionInfo = false

    private let background = Color(
        red: 15 / 255,
        green: 12 / 255,
        blue: 27 / 255
    )

    private let purple = Color(
        red: 130 / 255,
        green: 45 / 255,
        blue: 245 / 255
    )

    var body: some View {
        ZStack {
            background.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 20) {
                    header

                    VStack(alignment: .leading, spacing: 18) {
                        Text("FLASH CONTROL")
                            .font(.caption.bold())
                            .foregroundStyle(.secondary)

                        toggleRow(
                            title: "Panel Enabled",
                            subtitle: "Show or hide FLASH controls",
                            value: $panelEnabled
                        )

                        Divider().overlay(.white.opacity(0.1))

                        toggleRow(
                            title: "Auto Drop",
                            subtitle: "Automatically send typed text",
                            value: $autoDropEnabled
                        )

                        Divider().overlay(.white.opacity(0.1))

                        toggleRow(
                            title: "Voice Input",
                            subtitle: "Enable voice-input feature",
                            value: $voiceInputEnabled
                        )
                    }
                    .padding(18)
                    .background(Color.white.opacity(0.06))
                    .clipShape(RoundedRectangle(cornerRadius: 20))

                    VStack(alignment: .leading, spacing: 16) {
                        Text("AUTO DROP SETTINGS")
                            .font(.caption.bold())
                            .foregroundStyle(.secondary)

                        HStack {
                            Text("Delay")
                            Spacer()
                            Text("\(delayMilliseconds) ms")
                                .foregroundStyle(
                                    Color(red: 0.81, green: 0.67, blue: 1)
                                )
                                .monospacedDigit()
                        }

                        Slider(
                            value: Binding(
                                get: { Double(delayMilliseconds) },
                                set: { delayMilliseconds = Int($0) }
                            ),
                            in: 0...500,
                            step: 10
                        )
                        .tint(purple)

                        HStack {
                            Text("Characters per drop")
                            Spacer()

                            Stepper(
                                "\(alphabetCount)",
                                value: $alphabetCount,
                                in: 1...10
                            )
                            .fixedSize()
                        }
                    }
                    .padding(18)
                    .background(Color.white.opacity(0.06))
                    .clipShape(RoundedRectangle(cornerRadius: 20))

                    VStack(alignment: .leading, spacing: 12) {
                        Text("SENDING POSITION")
                            .font(.caption.bold())
                            .foregroundStyle(.secondary)

                        Text(
                            "Set the position used by FLASH when sending."
                        )
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                        Button {
                            showingPositionInfo = true
                        } label: {
                            Label(
                                "Set Sending Position",
                                systemImage: "scope"
                            )
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(purple)
                            .foregroundStyle(.white)
                            .clipShape(
                                RoundedRectangle(cornerRadius: 14)
                            )
                        }
                    }
                    .padding(18)
                    .background(Color.white.opacity(0.06))
                    .clipShape(RoundedRectangle(cornerRadius: 20))

                    Text("FLASH 🌙 • Quick Send")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .padding(.bottom, 12)
                }
                .padding(18)
            }
        }
        .preferredColorScheme(.dark)
        .alert("Set Sending Position", isPresented: $showingPositionInfo) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(
                "This screen is the settings interface. " +
                "Actual sending-position control requires integration " +
                "with the supported iOS app and keyboard behavior."
            )
        }
    }

    private var header: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(purple)
                    .frame(width: 58, height: 58)

                Image(systemName: "moon.stars.fill")
                    .font(.system(size: 26))
                    .foregroundStyle(.white)
            }

            VStack(alignment: .leading, spacing: 5) {
                Text("FLASH 🌙")
                    .font(.title.bold())
                    .foregroundStyle(.white)

                Text("AUTO DROP CONTROL PANEL")
                    .font(.caption2.bold())
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding(.vertical, 8)
    }

    private func toggleRow(
        title: String,
        subtitle: String,
        value: Binding<Bool>
    ) -> some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 5) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.white)

                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Toggle(title, isOn: value)
                .labelsHidden()
                .tint(.purple)
        }
    }
}

#Preview {
    ContentView()
}
