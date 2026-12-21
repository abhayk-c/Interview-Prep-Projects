//
//  WordleGameApp.swift
//  WordleGame
//
//  Created by Abhay Curam on 11/27/26.
//

import SwiftUI

@main
struct WordleGameApp: App {
    
    @State private var gridModel = WordleGameGridModel()
    
    var body: some Scene {
        WindowGroup {
            WordleGameView(gridModel)
        }
    }
}
