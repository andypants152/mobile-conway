//
//  ConwayView.swift
//  mobile-conway
//
//  Created by Andy Meyer on 7/6/26.
//

import SwiftUI

struct ConwayView: View {
    @StateObject private var model = ConwayModel()

    var body: some View {
        VStack(spacing: 24) {
            LazyVGrid(columns: columns, spacing: 2) {
                ForEach(model.cells.indices, id: \.self) { index in
                    Rectangle()
                        .fill(model.cells[index] ? Color.accentColor : Color.secondary.opacity(0.15))
                        .aspectRatio(1, contentMode: .fit)
                        .overlay(
                            Rectangle()
                                .stroke(Color.secondary.opacity(0.25), lineWidth: 1)
                        )
                        .onTapGesture {
                            model.toggleCell(at: index)
                        }
                }
            }
            .padding(2)
            .background(Color.secondary.opacity(0.25))
            .aspectRatio(1, contentMode: .fit)

            Button("Reset") {
                model.reset()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }

    private var columns: [GridItem] {
        Array(repeating: GridItem(.flexible(), spacing: 2), count: model.gridSize)
    }
}

#Preview {
    ConwayView()
}
