//
//  TabBarView.swift
//  AIChat
//
//  Created by Juan Carlos Pazos on 13/05/26.
//

import SwiftUI

struct TabBarView: View {
    var body: some View {
        TabView {
            Tab {
                ExploreView()
            } label: {
                Label("Explore", systemImage: "eyes")
            }
            
            Tab {
                ChatView()
            } label: {
                Label("Chats", systemImage: "bubble.left.and.bubble.right.fill")
            }
            
            Tab {
                ProfileView()
            } label: {
                Label("Profile", systemImage: "person.fill")
            }
        }
    }
}

#Preview {
    TabBarView()
}
