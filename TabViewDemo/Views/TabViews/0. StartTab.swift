//
//  0. StarTab.swift
//  TabViewDemo
//
//  Created by Victor dos Santos Feitosa on 03/10/24.
//

import SwiftUI

struct StartTab: View {
    @State private var router = Router()
    var body: some View {
        TabView(selection: $router.selectedTab) {
            ForEach(TabViewEnum.allCases) { tab in
                let tabItem = tab.tabItem
                Tab(
                    tabItem.name,
                    systemImage: tabItem.systemImage,
                    value: tab) {
                        tab
                            .toolbarVisibility(.hidden, for: .tabBar)
                    }
            }
        }
        .environment(router)
        .safeAreaInset(edge: .bottom) {
//            CustomTabBar(selectedTab: $router.selectedTab)
//            SemiCircleTabBar(selectedTab: $router.selectedTab)
            VerticalRevealTabBar(selectedTab: $router.selectedTab)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.trailing)
        }
    }
}

#Preview {
    StartTab()
}

@Observable
class Router {
    var selectedTab: TabViewEnum = .home
}
