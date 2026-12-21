//
//  WordleGameView.swift
//  WordleGame
//
//  Created by Abhay Curam on 11/27/26.
//

import SwiftUI

public struct WordleGameView: View {
    
    private var gridModel: WordleGameGridModel
    
    public init(_ gridModel: WordleGameGridModel) {
        self.gridModel = gridModel
    }
    
    public var body: some View {
        GeometryReader { geometry in
            let cellSpacing = 10.0
            let gridPadding = 20.0
            let availableWidth = geometry.size.width - ((cellSpacing * 4) + (gridPadding * 2))
            let cellSize = availableWidth / 5
            WordleGameGridView(gridModel, cellSize)
            WordleGameHiddenTextInputView(true) { textInput in
                gridModel.updateWithString(textInput)
            }
        }
    }
    
    private struct WordleGameGridView: View {
        
        private let gridModel: WordleGameGridModel
        private let cellSpacing: CGFloat
        private let gridPadding: CGFloat
        private let cellSize: CGFloat
        
        init(_ gridModel: WordleGameGridModel,
             _ cellSize: CGFloat,
             _ cellSpacing: CGFloat = 10.0,
             _ gridPadding: CGFloat = 20.0) {
            self.gridModel = gridModel
            self.cellSpacing = cellSpacing
            self.cellSize = cellSize
            self.gridPadding = gridPadding
        }
        
        var body: some View {
            ScrollView() {
                VStack(spacing: cellSpacing) {
                    ForEach(0..<6) { rowIndex in
                        HStack(spacing: cellSpacing) {
                            ForEach(0..<5) { colIndex in
                                WordleGameGridCellView(cellSize,
                                                       gridModel.currentCharacters[rowIndex][colIndex])
                            }
                        }
                    }
                }
                .padding([.trailing, .leading, .top, .bottom], gridPadding)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        
    }
    
    private struct WordleGameGridCellView: View {
        
        private let cellSize: CGFloat
        private let character: Character
        
        init(_ cellSize: CGFloat, _ character: Character) {
            self.cellSize = cellSize
            self.character = character
        }
        
        var body: some View {
            ZStack {
                Rectangle()
                    .fill(.white)
                    .border(.gray, width: 2)
                Text(String(character))
                    .font(.system(size: cellSize, weight: .light))
                    .lineLimit(1)
                    .minimumScaleFactor(0.2)
            }
            .frame(width: cellSize, height: cellSize)
        }
    }
    
    private struct WordleGameHiddenTextInputView: View {
        
        @FocusState private var shouldFocus: Bool
        @State private var inputText: String = ""
        private var shouldAutoFocus: Bool
        private let maxLength: Int
        private var onTextInputChanged: ((String) -> Void)?
        
        init(_ shouldAutoFocus: Bool = false,
             _ maxLength: Int = 30,
             _ onTextInputChanged: ((String) -> Void)? = nil) {
            self.shouldAutoFocus = shouldAutoFocus
            self.maxLength = maxLength
            self.onTextInputChanged = onTextInputChanged
        }
        
        var body: some View {
            TextField("", text: $inputText)
                .focused($shouldFocus)
                .textInputAutocapitalization(.characters)
                .autocorrectionDisabled()
                .frame(width: 0, height: 0)
                .opacity(0)
                .onAppear {
                    if shouldAutoFocus {
                        shouldFocus = true
                    }
                }
                .onChange(of: inputText) { oldValue, newValue in
                    let sanitizedString = newValue.components(separatedBy: .whitespacesAndNewlines).joined()
                    let trimmedString = String(sanitizedString.prefix(maxLength))
                    inputText = trimmedString
                    onTextInputChanged?(inputText)
                }
        }
        
    }
    
}

#Preview {
    WordleGameView(WordleGameGridModel())
}
