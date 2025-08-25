import SwiftUI
import Observation

// MARK: - Shared Model
@Observable
class CounterModel {
    var count: Int = 0
}

// MARK: - Parent View
struct ContentView: View {
    @State private var counter = CounterModel()
    
    var body: some View {
        VStack(spacing: 32) {
            CounterAView(counter: counter)
            CounterBView(counter: counter)
        }
        .padding()
    }
}

// MARK: - Child View A
struct CounterAView: View {
    @Bindable var counter: CounterModel
    
    var body: some View {
        VStack(spacing: 12) {
            Text("View A — Count: \(counter.count)")
                .font(.headline)
            Button("Increment from A") {
                counter.count += 1
            }
            .buttonStyle(.borderedProminent)
        }
    }
}

// MARK: - Child View B
struct CounterBView: View {
    @Bindable var counter: CounterModel
    
    var body: some View {
        VStack(spacing: 12) {
            Text("View B — Count: \(counter.count)")
                .font(.headline)
            Button("Increment from B") {
                counter.count += 1
            }
            .buttonStyle(.borderedProminent)
        }
    }
}

// MARK: - Preview
#Preview {
    ContentView()
}

