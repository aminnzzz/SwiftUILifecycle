//
//  ContentView.swift
//  SwiftUILifecycle
//
//  Created by amin nazemzadeh on 12/1/25.
//

import SwiftUI

struct ExampleProperty {
    init(location: String) {
        print("Creating ExampleProperty from \(location)")
    }
}

struct ExampleModifier: ViewModifier {
    init(location: String) {
        print("Creating ExampleModifier from \(location)")
    }

    func body(content: Content) -> some View {
        print("In ExampleModifier.body()")
        return content
    }
}

@Observable
final class ContentViewModel {
    var str: String {
        get {
            print("In ContentViewModel str get")
            return "str"
        }

        set {
            print("In ContentViewModel str set")
        }
    }

    var str2: String {
        willSet {
            print("In ContentViewModel str2 will set")
        }

        didSet {
            print()
        }
    }

    init() {
        print("In ContentViewModel str2 did set")
        self.str2 = "str2"
        self.str = "str"
    }
}

struct ContentView: View {
    @State private var property = ExampleProperty(location: "ContentView")
    @State private var viewModel = ContentViewModel()

    var body: some View {
        print("In ContentView.body")

        return NavigationLink("Hello, world!") {
            DetailView()
        }
        .modifier(ExampleModifier(location: "ContentView"))
        .task { print("In first task") }
        .task { print("In second task") }
        .onAppear { print("In first onAppear") }
        .onAppear { print("In second onAppear") }
    }

    init() {
        print("In ContentView.init")
    }
}

@Observable
final class DetailViewModel {
    var str: String {
        get {
            print("In DetailViewModel str get")
            return "str"
        }

        set {
            print("In DetailViewModel str set")
        }
    }

    var str2: String {
        willSet {
            print("In DetailViewModel str2 will set")
        }

        didSet {
            print()
        }
    }

    init() {
        print("In DetailViewModel str2 did set")
        self.str2 = "str2"
        self.str = "str"
    }
}

struct DetailView: View {
    @State private var property = ExampleProperty(location: "DetailView")
    @State private var viewModel = DetailViewModel()

    var body: some View {
        print("In DetailView.body")

        return Text("Hello, world!")
            .modifier(ExampleModifier(location: "DetailView"))
            .task { print("In detail task") }
            .onAppear { print("In detail onAppear") }
    }

    init() {
        print("In DetailView.init")
    }
}
