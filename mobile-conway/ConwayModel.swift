//
//  ConwayModel.swift
//  mobile-conway
//
//  Created by Andy Meyer on 7/6/26.
//

import Foundation
internal import Combine

class ConwayModel: ObservableObject {
    let gridSize: Int
    @Published var cells: [Bool]

    init(gridSize: Int = 16) {
        self.gridSize = gridSize
        self.cells = Array(repeating: false, count: gridSize * gridSize)
    }

    func reset() {
        cells = Array(repeating: false, count: gridSize * gridSize)
    }

    func toggleCell(at index: Int) {
        guard index >= 0 && index < cells.count else { return }
        cells[index].toggle()
    }
}
