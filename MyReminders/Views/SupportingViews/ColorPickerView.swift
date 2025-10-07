//
//  ColorPickerView.swift
//  MyReminders
//
//  Created by Ernest Mwangi on 30/09/2025.
//

import SwiftUI

struct ColorPickerView: View {
    // MARK: - PROPERTIES
    @Binding var selectedColor: Color

    let colorOptions: [Color] = [.red, .orange, .yellow, .green, .blue, .purple, .brown]
    // MARK: - BODY
    var body: some View {
        HStack(spacing: 10) {
            ForEach(colorOptions, id: \.self) { color in
                ZStack {
                    Circle()
                        .fill()
                        .foregroundStyle(color)
                        .padding(2)

                    Circle()
                        .strokeBorder(selectedColor == color ? .gray.opacity(0.6) : .clear, lineWidth: 2.5)
                        .scaleEffect(CGSize(width: 1.2, height: 1.2))
                }//: ZSTACK
                .onTapGesture {
                    withAnimation {
                        selectedColor = color
                    }
                }
            }
        }
        .padding(5)
        .frame(maxWidth: .infinity, maxHeight: 100)
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    }
}

#Preview {
    ColorPickerView(selectedColor: .constant(.orange))
}
