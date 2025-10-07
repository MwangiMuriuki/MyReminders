//
//  SingleListItem.swift
//  MyReminders
//
//  Created by Ernest Mwangi on 07/10/2025.
//

import SwiftUI

struct SingleListItem: View {

    let myListItem: FetchedResults<MyLists>

    var body: some View {
        NavigationStack{
            ForEach(myListItem) { listItem in
                NavigationLink {
                    ListDetailView(myList: listItem)
                } label: {
                    HStack (spacing: 10){
                        Image(systemName: "list.bullet.circle.fill")
                            .font(.system(size: 34))
                            .padding(-4)
                            .background(.white)
                            .foregroundColor(Color(listItem.color ?? .blue))
                            .clipShape(Circle())
                            .padding(.horizontal, 8)

                        Text(listItem.listName ?? "Blank")
                            .font(Font.subheadline)
                            .foregroundStyle(Color(.label))

                        Spacer()

                        Image(systemName: "chevron.right")
                            .foregroundStyle(.gray)
                            .frame(width: 20, height: 20)
                            .padding(.trailing, 10)
                    }
                    .padding(.vertical, 8)
                }
            }
        }

    }
}

//#Preview {
//    SingleListItem(myListItem: <#FetchedResults<MyLists>#>)
//}
