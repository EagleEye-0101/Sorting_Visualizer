//
//  ContentView.swift
//  Project_Zero
//
//  Created by student on 23/12/25.
//

import SwiftUI


struct SortingVisualizer: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {

    @State private var numbers: [Int] = []
    @State private var isSorting = false
    @State private var speed: Double = 0.3

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {

                Text("Sorting Visualizer")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("Watch how Bubble Sort works step by step")
                    .font(.subheadline)
                    .foregroundColor(.gray)

                // Bars
                HStack(alignment: .bottom, spacing: 6) {
                    ForEach(numbers, id: \.self) { value in
                        RoundedRectangle(cornerRadius: 6)
                            .fill(Color.blue)
                            .frame(width: 20, height: CGFloat(value) * 3)
                            .animation(.easeInOut, value: numbers)
                    }
                }
                .frame(height: 300)
                .padding()

                // Speed control
                VStack {
                    Text("Animation Speed")
                    Slider(value: $speed, in: 0.05...1)
                }
                .padding(.horizontal)

                // Buttons
                HStack(spacing: 20) {

                    Button("Generate") {
                        generateNumbers()
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(isSorting)

                    Button("Sort") {
                        bubbleSort()
                    }
                    .buttonStyle(.bordered)
                    .disabled(isSorting)
                }

                Spacer()
            }
            .padding()
            .navigationTitle("SwiftUI Demo")
            .onAppear {
                generateNumbers()
            }
        }
    }

    // MARK: - Logic

    func generateNumbers() {
        numbers = (1...10).map { _ in Int.random(in: 10...90) }
    }

    func bubbleSort() {
        isSorting = true

        DispatchQueue.global(qos: .userInitiated).async {
            for i in 0..<numbers.count {
                for j in 0..<numbers.count - i - 1 {
                    if numbers[j] > numbers[j + 1] {
                        DispatchQueue.main.async {
                            numbers.swapAt(j, j + 1)
                        }
                        Thread.sleep(forTimeInterval: speed)
                    }
                }
            }

            DispatchQueue.main.async {
                isSorting = false
            }
        }
    }
}

#Preview {
    ContentView()
}

