import SwiftUI

struct ContentView: View {

    @State private var selectedTab: Int = 0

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
    ]

    private let tabs = ["AIM", "VISUAL", "MISC", "OFFSET"]

    private let red = Color(
        red: 0.88,
        green: 0.07,
        blue: 0.12
    )

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color.black,
                    Color(red: 0.12, green: 0.015, blue: 0.025)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 18) {

                // HEADER
                HStack {
                    Text("♛ LP")
                        .font(.system(size: 30, weight: .black))
                        .foregroundStyle(Color.white)

                    Spacer()

                    Text("ARENA OF VALOR")
                        .font(
                            .system(
                                size: 10,
                                weight: .bold,
                                design: .monospaced
                            )
                        )
                        .foregroundStyle(red)
                }

                // TAB BUTTONS
                HStack(spacing: 7) {
                    ForEach(
                        Array(tabs.enumerated()),
                        id: \.offset
                    ) { index, title in

                        Button {
                            selectedTab = index
                        } label: {
                            Text(title)
                                .font(
                                    .system(
                                        size: 11,
                                        weight: .heavy
                                    )
                                )
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(
                                    selectedTab == index
                                    ? red
                                    : Color.white.opacity(0.08)
                                )
                                .foregroundStyle(Color.white)
                                .clipShape(
                                    RoundedRectangle(cornerRadius: 9)
                                )
                        }
                    }
                }

                // CONTENT
                Group {
                    if selectedTab == 0 {

                        VStack(alignment: .leading, spacing: 8) {
                            toggleList([
                                "Aim panel (demo)",
                                "FOV indicator (demo)",
                                "Smooth control (demo)"
                            ])

                            info("Các công tắc chỉ minh họa giao diện.")
                        }

                    } else if selectedTab == 1 {

                        VStack(alignment: .leading, spacing: 8) {
                            toggleList([
                                "FPS badge",
                                "Ping badge",
                                "Compact overlay"
                            ])

                            info("Tùy chọn hiển thị minh họa.")
                        }

                    } else if selectedTab == 2 {

                        VStack(alignment: .leading, spacing: 8) {
                            toggleList([
                                "Remember panel position",
                                "Haptic feedback",
                                "Show status line"
                            ])

                            info("Cấu hình demo cục bộ.")
                        }

                    } else {

                        VStack(alignment: .leading, spacing: 14) {

                            Text("OFFSET CONFIGURATION")
                                .font(
                                    .system(
                                        size: 12,
                                        weight: .heavy
                                    )
                                )
                                .foregroundStyle(red)

                            offsetRow("Player", "0x00000000")
                            offsetRow("Camera", "0x00000000")
                            offsetRow("View", "0x00000000")

                            info("Các giá trị chỉ là placeholder.")
                        }
                    }
 
