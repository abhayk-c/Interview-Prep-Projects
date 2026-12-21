//
//  Untitled.swift
//  WordleGame
//
//  Created by Abhay Curam on 11/28/26.
//

import SwiftUI

@Observable
public class WordleGameGridModel {
    
    public static let numRows: Int = 6
    public static let numCols: Int = 5
    
    public private(set) var currentCharacters: [[Character]]
    
    public init() {
        self.currentCharacters = Array(repeating: Array(repeating: " ", count: 5), count: 6)
    }
    
    public func updateWithString(_ string: String) {
        guard string.count <= WordleGameGridModel.numRows * WordleGameGridModel.numCols else { return }
        let characters = Array(string)
        currentCharacters = Array(repeating: Array(repeating: " ", count: 5), count: 6)
        for index in 0..<characters.count {
            let col = index % WordleGameGridModel.numCols
            let row = index / WordleGameGridModel.numCols
            currentCharacters[row][col] = characters[index]
        }
    }
    
}
