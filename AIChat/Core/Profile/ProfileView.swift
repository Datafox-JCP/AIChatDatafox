//
//  ProfileView.swift
//  AIChat
//
//  Created by Juan Carlos Pazos on 13/05/26.
//

import SwiftUI

struct ProfileView: View {
    
    @State private var showSttingsView = false
    
    var body: some View {
        NavigationStack {
            Text("Profile")
                .navigationTitle("Profile")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        settingsButton
                    }
                }
        }
        .sheet(isPresented: $showSttingsView) {
            Text("SettingsView")
        }
    }
    
    private var settingsButton: some View {
        Button {
            onSettingsButtonPressed()
        } label: {
            Image(systemName: "gear")
                .font(.headline)
        }
    }
    
    private func onSettingsButtonPressed() {
        showSttingsView.toggle()
    }
}

#Preview {
    ProfileView()
}
