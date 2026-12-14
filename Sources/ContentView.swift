

import SwiftUI

private let flashGroupID = "group.com.flash.iphone"

struct ContentView: View {
    @State private var autoDrop = false
    @State private var quantity = 3
    @State private var delay = 100
    @State private var selectedTab = 0

    private let purple = Color(red: 0.60, green: 0.30, blue: 1.0)
    private let bg = Color(red: 0.055, green: 0.035, blue: 0.11)

    private var sharedDefaults: UserDefaults? {
        UserDefaults(suiteName: flashGroupID)
    }

    var body: some View {
        ZStack {
            bg.ignoresSafeArea()

            VStack(spacing: 0) {
                header

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        welcomeCard
                        autoDropCard
                        settingsCard
                        positionCard
                        statusCard
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 18)
                    .padding(.bottom, 24)
                }

                bottomBar
            }
        }
        .preferredColorScheme(.dark)
        .onAppear {
            loadSettings()
        }
        .onChange(of: autoDrop) { _ in saveSettings() }
        .onChange(of: quantity) { _ in saveSettings() }
        .onChange(of: delay) { _ in saveSettings() }
    }

    private func loadSettings() {
        guard let defaults = sharedDefaults else { return }
        autoDrop = defaults.bool(forKey: "autoDrop")
        quantity = max(1, min(10, defaults.integer(forKey: "quantity") == 0
            ? 3 : defaults.integer(forKey: "quantity")))
        delay = max(0, min(1000, defaults.integer(forKey: "delay") == 0
            ? 100 : defaults.integer(forKey: "delay")))
    }

    private func saveSettings() {
        guard let defaults = sharedDefaults else { return }
        defaults.set(autoDrop, forKey: "autoDrop")
        defaults.set(quantity, forKey: "quantity")
        defaults.set(delay, forKey: "delay")
    }

    private var header: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 15)
                    .fill(purple.opacity(0.20))
                    .frame(width: 50, height: 50)

                Image(systemName: "moon.stars.fill")
                    .font(.system(size: 25))
                    .foregroundStyle(purple)
            }

            VStack(alignment: .leading, spacing: 3) {
                Text("FLASH")
                    .font(.system(size: 25, weight: .heavy))
                    .tracking(2)

                Text("QUICK SEND")
                    .font(.system(size: 10, weight: .semibold))
                    .tracking(3)
                    .foregroundStyle(.white.opacity(0.55))
            }

            Spacer()

            Image(systemName: "iphone")
                .font(.system(size: 20))
                .foregroundStyle(purple)
                .padding(12)
                .background(.white.opacity(0.06))
                .clipShape(Circle())
        }
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 15)
    }

    private var welcomeCard: some View {
        VStack(alignment: .leading, spacing: 9) {
            Text("YOUR MESSAGES, YOUR SPEED")
                .font(.system(size: 10, weight: .bold))
                .tracking(2)
                .foregroundStyle(purple)

            Text("Ready to send?")
                .font(.system(size: 27, weight: .bold))

            Text("Manage your Auto Drop preferences in one place.")
                .font(.system(size: 13))
                .foregroundStyle(.white.opacity(0.65))
                .fixedSize(horizontal: false, vertical: true)

            HStack(spacing: 6) {
                Circle()
                    .fill(autoDrop ? .green : .gray)
                    .frame(width: 7, height: 7)

                Text(autoDrop ? "Auto Drop enabled" : "Auto Drop is off")
                    .font(.system(size: 11, weight: .medium))
            }
            .padding(.top, 5)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.22, green: 0.10, blue: 0.39),
                    Color(red: 0.10, green: 0.07, blue: 0.20)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .overlay {
            RoundedRectangle(cornerRadius: 22)
                .stroke(purple.opacity(0.35), lineWidth: 1)
        }
        .clipShape(RoundedRectangle(cornerRadius: 22))
    }

    private var autoDropCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            sectionTitle("AUTO DROP", icon: "bolt.fill")

            HStack {
                VStack(alignment: .leading, spacing: 5) {
                    Text("Auto Drop")
                        .font(.system(size: 16, weight: .semibold))

                    Text("Enable your sending preferences")
                        .font(.system(size: 11))
                        .foregroundStyle(.white.opacity(0.55))
                }

                Spacer()

                Toggle("Auto Drop", isOn: $autoDrop)
                    .labelsHidden()
                    .tint(purple)
            }
        }
        .padding(18)
        .background(cardBackground)
    }

    private var settingsCard: some View {
        VStack(alignment: .leading, spacing: 20) {
            sectionTitle("DROP SETTINGS", icon: "slider.horizontal.3")

            VStack(spacing: 10) {
                HStack {
                    Label("Drop Quantity", systemImage: "repeat")
                        .font(.system(size: 13, weight: .medium))

                    Spacer()

                    Text("\(quantity)")
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(purple)
                        .monospacedDigit()
                }

                Slider(
                    value: Binding(
                        get: { Double(quantity) },
                        set: { quantity = Int($0) }
                    ),
                    in: 1...10,
                    step: 1
                )
                .tint(purple)

                HStack {
                    Text("1")
                    Spacer()
                    Text("10")
                }
                .font(.system(size: 10))
                .foregroundStyle(.white.opacity(0.45))
            }

            Divider().overlay(.white.opacity(0.10))

            VStack(spacing: 10) {
                HStack {
                    Label("Sending Delay", systemImage: "timer")
                        .font(.system(size: 13, weight: .medium))

                    Spacer()

                    Text("\(delay) ms")
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(purple)
                        .monospacedDigit()
                }

                Slider(
                    value: Binding(
                        get: { Double(delay) },
                        set: { delay = Int($0) }
                    ),
                    in: 0...1000,
                    step: 50
                )
                .tint(purple)

                HStack {
                    Text("0 ms")
                    Spacer()
                    Text("1000 ms")
                }
                .font(.system(size: 10))
                .foregroundStyle(.white.opacity(0.45))
            }
        }
        .padding(18)
        .background(cardBackground)
    }

    private var positionCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("SEND POSITION", icon: "scope")

            HStack(spacing: 13) {
                Image(systemName: "hand.tap.fill")
                    .font(.system(size: 23))
                    .foregroundStyle(purple)
                    .frame(width: 48, height: 48)
                    .background(purple.opacity(0.14))
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                VStack(alignment: .leading, spacing: 5) {
                    Text("Set Sending Position")
                        .font(.system(size: 14, weight: .semibold))

                    Text("iOS keyboard extensions cannot tap arbitrary screen positions.")
                        .font(.system(size: 11))
                        .foregroundStyle(.white.opacity(0.58))
                        .fixedSize(horizontal: false, vertical: true)
                }
            }

            Text("Position setup is not connected yet.")
                .font(.system(size: 10))
                .foregroundStyle(.white.opacity(0.42))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .background(cardBackground)
    }

    private var statusCard: some View {
        HStack(spacing: 12) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 24))
                .foregroundStyle(.green)

            VStack(alignment: .leading, spacing: 4) {
                Text("Interface Ready")
                    .font(.system(size: 14, weight: .bold))

                Text("Keyboard integration still in progress")
                    .font(.system(size: 11))
                    .foregroundStyle(.white.opacity(0.55))
            }

            Spacer()
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(cardBackground)
    }

    private var bottomBar: some View {
        HStack {
            tabItem("house.fill", title: "Home", index: 0)
            Spacer()
            tabItem("chart.bar.fill", title: "Stats", index: 1)
            Spacer()
            tabItem("questionmark.circle.fill", title: "Help", index: 2)
            Spacer()
            tabItem("info.circle.fill", title: "About", index: 3)
        }
        .padding(.horizontal, 27)
        .padding(.top, 12)
        .padding(.bottom, 8)
        .background(bg)
        .overlay(alignment: .top) {
            Rectangle()
                .fill(.white.opacity(0.09))
                .frame(height: 1)
        }
    }

    private func tabItem(
        _ symbol: String,
        title: String,
        index: Int
    ) -> some View {
        Button {
            selectedTab = index
        } label: {
            VStack(spacing: 5) {
                Image(systemName: symbol)
                    .font(.system(size: 17))

                Text(title)
                    .font(.system(size: 10, weight: .medium))
            }
            .foregroundStyle(
                selectedTab == index ? purple : .white.opacity(0.45)
            )
        }
        .buttonStyle(.plain)
    }

    private func sectionTitle(
        _ title: String,
        icon: String
    ) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .foregroundStyle(purple)

            Text(title)
                .font(.system(size: 11, weight: .bold))
                .tracking(1.5)
        }
    }

    private var cardBackground: some View {
        RoundedRectangle(cornerRadius: 20)
            .fill(Color.white.opacity(0.045))
            .overlay {
                RoundedRectangle(cornerRadius: 20)
                    .stroke(.white.opacity(0.08), lineWidth: 1)
            }
    }
}

#Preview {
    ContentView()
}
