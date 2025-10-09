//
//  ContentView.swift
//  MyReminders
//
//  Created by Ernest Mwangi on 30/09/2025.
//

import SwiftUI

struct HomeView: View {
    //MARK: - PROPERTIES
    @State private var isAddListPresented: Bool = false
    @State private var isAddReminderPresented: Bool = false

    @FetchRequest(sortDescriptors: [])
    private var myRemindersList: FetchedResults<MyLists>

    //MARK: - BODY
    var body: some View {
        NavigationStack {
            VStack {

                HStack {
                    Text("My Lists")
                        .font(Font.title2.bold())
                    Spacer()
                }

                if myRemindersList.isEmpty {
                    Spacer()

                    Text("No Lists Found")
                        .font(Font.default)

                    Spacer()
                }
                else{
                    SingleListItem(myListItem: myRemindersList)
                        .padding(.vertical, 10)
                }


            }//: CONTENT VSTACK
            .padding()
            .sheet(isPresented: $isAddListPresented) {
                NavigationView {
                    AddListView { name, color in
                        do {
                            try RemindersService.saveMyList(name, color)
                        }
                        catch {
                            print(error)
                        }

                    }
                }
            }
            .sheet(isPresented: $isAddReminderPresented) {
                NavigationView {
                    AddReminderView(reminderLists: myRemindersList)
                }
            }
            .toolbar {
                // MARK: - Top Bar
                ToolbarItem(placement: .topBarTrailing) {
                    Button {

                    } label: {
                        Image(systemName: "magnifyingglass")
                    }
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isAddListPresented.toggle()
                    } label: {
                        Image(systemName: "text.badge.plus")
                    }

                }

                ToolbarSpacer(.fixed, placement: .topBarTrailing)

                ToolbarItem(placement: .topBarTrailing) {
                    Button("Edit"){

                    }
                }

                // MARK: - Bottom Bar
                ToolbarSpacer(.flexible, placement: .bottomBar)

                ToolbarItem(placement: .bottomBar) {
                    Button("Add", systemImage: "plus") {
                        isAddReminderPresented.toggle( )
                    }
                    .buttonStyle(MyButtonStyle())

                }
            }


            Spacer()
        }
    }
}

#Preview {
    HomeView()
}


struct MyButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundColor(.white)
            .padding(10)
            .background(
                Circle()
                    .fill(.blue.opacity(0.9))
            )
            .scaleEffect(configuration.isPressed ? 0.92 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

struct MyNewButtonStyle: ButtonStyle {
    let color: Color
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundColor(.white)
            .padding(10)
            .background(
                Circle()
                    .fill(color.opacity(0.9))
            )
            .scaleEffect(configuration.isPressed ? 0.92 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}
