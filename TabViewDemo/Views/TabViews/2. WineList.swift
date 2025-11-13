//
//  2. WineList.swift
//  TabViewDemo
//
//  Created by Victor dos Santos Feitosa on 03/10/24.
//

import SwiftUI

struct WineList: View {
    var body: some View {
        NavigationStack{
            VStack {
                Image(systemName: "wineglass")
                    .resizable()
                    .scaledToFit()
                    .padding(40)
                    .frame(height: 400)
                Text("Wine List")
                    .font(.largeTitle)
                    .bold()
                    .navigationTitle("Wine List")
                Spacer()
            }
        }
    }
}

#Preview {
    WineList()
}
