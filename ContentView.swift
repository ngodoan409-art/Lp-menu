import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    @State private var enabled: [String: Bool] = [
        "Aim panel (demo)": false,
        "FOV indicator (demo)": false,
        "Smooth control (demo)": false,
        "FPS badge": true,
        "Ping badge": true,
        "Compact overlay": false,
        "Remember panel position": true,
        "Haptic feedback": false,
        "Show status line": true
    }

    private let tabs = ["AIM", "VISUAL", "MISC", "OFFSET"]
    private let red = Color(red: 0.88, green: 0.07, blue: 0.12)

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.black, Color(red: 0.12, green: 0.015, blue: 0.025)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()

            VStack(spacing: 18) {
                HStack {
                    Text("♛  LP")
                        .font(.system(size: 30, weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                    Spacer()
                    Text("ARENA OF VALOR")
                        .font(.system(size: 10, weight: .bold, design: .monospaced))
                        .foregroundStyle(red)
                }

                HStack(spacing: 7) {
                    ForEach(Array(tabs.enumerated()), id: \.offset) { index, title in
                        Button {
                            selectedTab = index
                        } label: {
                            Text(title)
                                .font(.system(size: 11, weight: .heavy))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(selectedTab == index ? red : Color.white.opacity(0.08))
                                .foregroundStyle(.white)
                                .clipShape(RoundedRectangle(cornerRadius: 9))
                        }
                    }
                }

                Group {
                    if selectedTab == 0 {
                        toggleList(["Aim panel (demo)", "FOV indicator (demo)", "Smooth control (demo)"])
                        info("Các công tắc chỉ minh họa giao diện, không tác động mục tiêu trong game.")
                    } else if selectedTab == 1 {
                        toggleList(["FPS badge", "Ping badge", "Compact overlay"])
                        info("Tùy chọn hiển thị minh họa trong ứng dụng.")
                    } else if selectedTab == 2 {
                        toggleList(["Remember panel position", "Haptic feedback", "Show status line"])
                        info("Cấu hình demo cục bộ.")
                    } else {
                        VStack(alignment: .leading, spacing: 14) {
                            Text("OFFSET CONFIGURATION")
                                .font(.system(size: 12, weight: .heavy))
                                .foregroundStyle(red)
                            offsetRow("Player", "0x00000000")
                            offsetRow("Camera", "0x00000000")
                            offsetRow("View", "0x00000000")
                            info("Giá trị 0x0 là placeholder, không phải offset Liên Quân. Ứng dụng không đọc hoặc sửa bộ nhớ game.")
                        }
                    }
                }
                .frame(maxWidth: .infinity, minHeight: 260, alignment: .topLeading)
                .padding(16)
                .background(Color.white.opacity(0.055))
                .clipShape(RoundedRectangle(cornerRadius: 14))

                HStack {
                    Circle().fill(.green).frame(width: 7, height: 7)
                    Text("UI DEMO  •  iOS")
                        .font(.system(size: 10, weight: .bold, design: .monospaced))
                        .foregroundStyle(.white.opacity(0.65))
                    Spacer()
                    Button("RESET") {
                        for key in enabled.keys { enabled[key] = false }
                    }
                    .font(.system(size: 10, weight: .heavy))
                    .foregroundStyle(red)
                }
                Spacer(minLength: 0)
            }
            .padding(18)
        }
    }

    @ViewBuilder
    private func toggleList(_ names: [String]) -> some View {
        VStack(spacing: 4) {
            ForEach(names, id: \.self) { name in
                Toggle(isOn: Binding(
                    get: { enabled[name, default: false] },
                    set: { enabled[name] = $0 }
                )) {
                    Text(name)
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(.white)
                }
                .tint(red)
                .padding(.vertical, 5)
            }
        }
    }

    private func info(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 11))
            .foregroundStyle(.white.opacity(0.6))
            .fixedSize(horizontal: false, vertical: true)
            .padding(.top, 10)
    }

    private func offsetRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title).foregroundStyle(.white.opacity(0.8))
            Spacer()
            Text(value)
                .font(.system(size: 12, weight: .medium, design: .monospaced))
                .foregroundStyle(.white)
        }
        .font(.system(size: 13))
    }
}
