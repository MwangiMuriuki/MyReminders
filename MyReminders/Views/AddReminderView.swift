//
//  AddReminderView.swift
//  MyReminders
//
//  Created by Ernest Mwangi on 06/10/2025.
//

import SwiftUI

struct AddReminderView: View {
    @Environment(\.dismiss) var dismiss
    @State private var reminderTitle: String = ""
    @State private var reminderNotes: String = ""
    @State private var reminderURL: String = ""
    @State private var reminderDate: Date = Date()
    @State private var reminderTime: Date = Date()

    @State private var isFormValid: Bool = false
    var body: some View {
        NavigationStack {
            VStack {
                Form {
                    ZStack(alignment: .leading) {
                        if reminderTitle.isEmpty {
                            Text("Title")
                                .foregroundStyle(.gray.opacity(0.5))
                                .padding(.horizontal, 2)
                                .padding(.vertical, 8)
                        }

                        TextEditor(text: $reminderTitle)
                            .font(Font.title2.bold())
                            .multilineTextAlignment(.leading)
                            .textFieldStyle(.plain)
                            .foregroundStyle(Color(.label))
                    }

                    ZStack(alignment: .topLeading) {
                        if reminderNotes.isEmpty {
                            Text("Notes")
                                .foregroundStyle(.gray.opacity(0.5))
                                .padding(.horizontal, 2)
                        }

                        TextEditor(text: $reminderNotes)
                            .font(Font.default)
                            .multilineTextAlignment(.leading)
                            .textFieldStyle(.plain)
                            .foregroundStyle(Color(.label))

                    }

                    TextField("URL", text: $reminderURL)
                        .font(Font.default)
                        .multilineTextAlignment(.leading)
                        .textFieldStyle(.plain)
                        .foregroundStyle(Color(.label))
                        .padding(.horizontal, 2)

                    Section("Date & Time") {
                        DatePicker("Date", selection: $reminderDate, displayedComponents: .date)

                        DatePicker("Time", selection: $reminderTime, displayedComponents: .hourAndMinute)

                    }

                    Section("More Options") {

                    }
                }





                Spacer()

            }
            .navigationTitle("New Reminder")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", systemImage: "xmark"){ dismiss() }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Add", systemImage: "checkmark"){

                    }
                    .disabled(!isFormValid)
                }
            }
        }
    }
}

#Preview {
    AddReminderView()
}
