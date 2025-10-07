//
//  ListDetailView.swift
//  MyReminders
//
//  Created by Ernest Mwangi on 07/10/2025.
//

import SwiftUI

struct ListDetailView: View {
    //MARK: - PROPERTIES
    let myList: MyLists
    @State private var isAddReminderPresented: Bool = false

    //MARK: - BODY
    var body: some View {

        NavigationStack {
            VStack{
                HStack{ //: To Replace this with a colored navigationTitle later
                    Text(myList.listName ?? "Title")
                        .font(Font.largeTitle.bold())
                        .foregroundStyle(Color(myList.color ?? .label))

                    Spacer()
                }
                .padding(.horizontal, 20)



                Spacer()

            }
            .foregroundStyle(Color(myList.color ?? .red))
            .sheet(isPresented: $isAddReminderPresented) {
                NavigationView {
                    AddReminderView()
                }
            }
            .toolbar {

                ToolbarItem(placement: .topBarTrailing) {
                    Button("Share", systemImage: "square.and.arrow.up") {

                    }
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button("More", systemImage: "ellipsis") {

                    }
                }

                // MARK: - Bottom Bar
                ToolbarSpacer(.flexible, placement: .bottomBar)

                ToolbarItem(placement: .bottomBar) {
                    Button("Add", systemImage: "plus") {
                        isAddReminderPresented.toggle( )
                    }
                    .buttonStyle(MyNewButtonStyle(color: Color(myList.color ?? .blue)))

                }
            }
        }
    }
}

//#Preview {
//    ListMainView(myList: PreviewData.myList)
//}
