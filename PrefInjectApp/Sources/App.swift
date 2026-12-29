import SwiftUI

@main struct MyApp: App {
    var body: some Scene { WindowGroup { ContentView() } }
}

struct ContentView: View {
    @State private var size = 120.0
    @State private var open = false
    var body: some View {
        ZStack {
            LinearGradient(colors: [.blue, .purple, .orange], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack(spacing: 30) {
                Text("Потяни круг").font(.title).bold()
                Image(systemName: "drop.fill")
                    .font(.system(size: 40))
                    .frame(width: size, height: size)
                    .glassEffect(.regular.interactive(), in: .circle)
                GlassEffectContainer(spacing: 20) {
                    HStack(spacing: 20) {
                        Button("Ещё") { withAnimation { open.toggle() } }.buttonStyle(.glass)
                        if open {
                            Button("Сброс") { size = 120 }.buttonStyle(.glassProminent)
                        }
                    }
                }
                Slider(value: $size, in: 60...220).padding()
            }
        }
    }
}