//
//  AppView.swift
//  AIChat
//
//  Created by Juan Carlos Pazos on 06/05/26.
//

import SwiftUI

struct AppView: View {
    
    @AppStorage("showTabbarView") var showTabBar = false
    
    var body: some View {
        AppViewBuilder(
            showTabBar: showTabBar,
            tabbarView: {
                TabBarView()
            },
            onboardingView: {
                WelcomeView()
            }
        )
    }
}

#Preview("AppView - Tabbar") {
    AppView(showTabBar: true)
}

#Preview("AppView - Onboarding") {
    AppView(showTabBar: false)
}
