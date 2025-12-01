//
//  SwiftUILifecycleApp.swift
//  SwiftUILifecycle
//
//  Created by amin nazemzadeh on 12/1/25.
//

import SwiftUI

@main
struct SwiftUILifecycleApp: App {
    @State private var property = ExampleProperty(location: "App")

    var body: some Scene {
        print("In App.body")

        return WindowGroup {
            NavigationStack {
                ContentView()
            }
        }
    }

    init() {
        print("In App.init")
    }
}
