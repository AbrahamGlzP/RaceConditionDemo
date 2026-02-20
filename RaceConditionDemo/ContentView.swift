//
//  ContentView.swift
//  RaceConditionDemo
//
//  Created by Abraham Gonzalez Puga on 20/02/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var viewModel = CartViewModel()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20){
                
                // Results
                HStack(spacing: 16) {
                    ResultCard(
                        title: "❌ Unsafe",
                        subtitle: "Without protection",
                        count: viewModel.unsafeCount,
                        expected: 500,
                        color: viewModel.unsafeCount == 500 ? .green : .red
                    )
                    ResultCard(
                        title: "✅ Safe",
                        subtitle: "With Actor",
                        count: viewModel.safeCount,
                        expected: 500,
                        color: viewModel.safeCount == 500 ? .green : .red
                    )
                }
                .padding(.horizontal)
                
                Button(viewModel.isRunning ? "Executing..." : "Simulate race condition") {
                    Task { await viewModel.runTest() }
                }
                .buttonStyle(.borderedProminent)
                .disabled(viewModel.isRunning)
                
                Text("Executes several times to check how unsafe differs between runs")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                
                // Event logger
                GroupBox {
                    ScrollView {
                        LazyVStack {
                            ForEach(viewModel.log, id: \.self) { entry in
                                Text(entry)
                                    .font(
                                        .system(.caption, design: .monospaced)
                                    )
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(4)
                    }
                    .frame(maxHeight: 200)
                }
                .padding(.horizontal)
                
                Spacer()
                
            }
            .padding(.top)
            .navigationTitle("Race conditions 🐢 🐇")
        }
    }
}

struct ResultCard: View {
    let title: String
    let subtitle: String
    let count: Int
    let expected: Int
    let color: Color
    
    var body: some View {
        GroupBox {
            VStack(spacing: 8) {
                Text(title).font(.headline)
                Text(subtitle).font(.caption).foregroundColor(.secondary)
                Text("\(count)")
                    .font(.system(size: 36, weight: .bold, design: .monospaced))
                    .foregroundColor(color)
                Text("esperado: \(expected)")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity)
        }
    }
}

#Preview {
    ContentView()
}
