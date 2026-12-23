//
//  MenialApp.swift
//  Menial
//
//  Created by Tufan Cakir on 20.12.26.
//

import SwiftUI

@main
struct MenialApp: App {

    @AppStorage("hasCompletedOnboarding")
    private var hasCompletedOnboarding = false

    @AppStorage("appLanguage")
    private var appLanguage = "system"

    var body: some Scene {

        WindowGroup {

            Group {

                if hasCompletedOnboarding {

                    StartView()
                        .transition(.opacity)

                } else {

                    OnboardingView()
                        .transition(.opacity)
                }
            }
            .animation(
                .smooth(duration: 0.4),
                value: hasCompletedOnboarding
            )
            .environment(
                \.locale,
                appLanguage == "system"
                    ? .autoupdatingCurrent
                    : Locale(identifier: appLanguage)
            )
            .preferredColorScheme(.dark)
            #if os(iOS)
                .statusBarHidden(true)
            #endif
        }
        #if os(macOS)
            .defaultSize(width: 1440, height: 900)
        #endif
    }
}
