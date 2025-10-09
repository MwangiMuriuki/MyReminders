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

    @State private var dateSelected: Bool = false
    @State private var timeSelected: Bool = false

    @State private var showDatePicker: Bool = false
    @State private var showtTimePicker: Bool = false

//    let reminderLists: MyLists

    @State private var remList: [String] = ["Reminders", "Work", "School", "Personal"]

    private var isFormValid: Bool {
        !reminderTitle.isEmpty
    }

    var body: some View {
        NavigationStack {
            VStack {
                Form {
                    VStack {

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

                        ZStack(alignment: .leading) {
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
                    }

                    TextField("URL", text: $reminderURL)
                        .font(Font.default)
                        .multilineTextAlignment(.leading)
                        .textFieldStyle(.plain)
                        .foregroundStyle(Color(.label))
                        .padding(.horizontal, 2)

                    Section("Date & Time") {
                        HStack {
                            Image(systemName: "calendar")
                                .padding(.trailing)

                            Toggle(isOn: $dateSelected) {
                                if dateSelected {
                                    VStack(alignment: .leading){
                                        Text("Date")

                                        Text("\(AppUtils.shared.dateConverter(dateString: reminderDate))")
                                            .font(Font.caption)
                                            .foregroundStyle(Color(.blue))
                                    }

                                }
                                else {
                                    Text("Date")
                                }
                            }
                        }


                        if dateSelected {
                            if !timeSelected {
                                DatePicker("", selection: $reminderDate, displayedComponents: .date)
                                    .datePickerStyle(.graphical)
                            }
                        }

                        HStack {
                            Image(systemName: "clock")
                                .padding(.trailing)

                            Toggle(isOn: $timeSelected) {
                                
                                if timeSelected{
                                    VStack(alignment: .leading){
                                        Text("Time")

                                        Text("\(AppUtils.shared.timeConverter(timeString: reminderTime))")
                                            .font(Font.caption)
                                            .foregroundStyle(Color(.blue))
                                    }

                                }
                                else {  Text("Time") }

                            }

                        }

                        if timeSelected {

                            DatePicker("", selection: $reminderTime, displayedComponents: .hourAndMinute)
                                .datePickerStyle(.wheel)
                        }

                    }

                    Section("More Options") {

                        Picker(selection: $remList) {

                        } label: {
                            HStack {
                                Image(systemName: "list.bullet.circle.fill")
                                    .font(.system(size: 28))
                                    .padding(-2)
                                    .background(.white)
                                    .foregroundColor(.orange)
                                    .clipShape(Circle())
                                    .shadow(color: .orange.opacity(0.3), radius: 14)

                                Text("List")
                                    .font(.default)

                                Spacer()

                                Text("List")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)


                            }
                        }
                        .pickerStyle(.navigationLink)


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
                    Button("Save", systemImage: "checkmark"){
                        do{
//                            try RemindersService.saveReminderToList(myList: reminderLists, reminderTitle: reminderTitle)

                        }
                        catch{
                            print("There was an error saving your reminder: \(error)")
                        }

                    }
                    .disabled(!isFormValid)
                }
            }
            .onChange(of: timeSelected) { oldValue, newValue in

            }
        }
    }
}

//#Preview {
//    AddReminderView(reminderLists: PreviewData.myList)
//}


