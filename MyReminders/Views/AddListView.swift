//
//  AddListView.swift
//  MyReminders
//
//  Created by Ernest Mwangi on 30/09/2025.
//

import SwiftUI

struct AddListView: View {
    // MARK: - PROPERTIES
    @State var listName: String = ""
    @State var listColor: Color = .blue
    @State private var selectedColor: Color = .blue
    @Environment(\.dismiss) private var dismiss
    private var isFormValid: Bool { !listName.isEmpty }

    let onSave: (String,  UIColor) -> Void //Closure

    //MARK: - BODY
    var body: some View {
        NavigationStack {
            VStack(spacing: 10) {

                RoundedRectangle(cornerRadius: 30, style: .continuous)
                    .fill(.ultraThickMaterial)
                    .frame(height: 200, alignment: .center)
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
                    .overlay {
                        VStack(alignment:.center, spacing: 15) {
                            Image(systemName: "list.bullet.circle.fill")
                                .font(.system(size: 100))
                                .padding(-8)
                                .background(.white)
                                .foregroundColor(selectedColor)
                                .clipShape(Circle())
                                .shadow(color: selectedColor.opacity(0.3), radius: 14)
                                .padding(.top, 30)

                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .fill(.gray.opacity(0.15))
                                .frame(height: 54)
                                .overlay {
                                    TextField("List Name", text: $listName)
                                        .font(Font.title2.bold())
                                        .multilineTextAlignment(.center)
                                        .textFieldStyle(.plain)
                                        .foregroundStyle(Color(selectedColor))
                                }
                                .padding(.horizontal)
                                .padding(.bottom)

                        }
                        .padding(20)

                    }

                RoundedRectangle(cornerRadius: 25, style: .continuous)
                    .fill(.ultraThickMaterial)
                    .frame(height: 70, alignment: .center)
                    .padding(.horizontal, 20)
                    .padding(.top, 5)
                    .overlay{
                        ColorPickerView(selectedColor: $selectedColor)
                            .padding(.horizontal, 30)
                    }


                Spacer()

            }
            .background(.gray.opacity(0.2))
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .toolbar(content: {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Done", systemImage: "checkmark"){
                        onSave(listName, UIColor(selectedColor))
                        
                        dismiss()
                    }
                    .disabled(!isFormValid)
                }

            })//: VSTACK
            .navigationBarTitle("New List")
            .navigationBarTitleDisplayMode(.inline)
            
        }//: NAVIGATIONSTACK

    }//:BODY
}

#Preview {
    AddListView { _, _ in }
}
