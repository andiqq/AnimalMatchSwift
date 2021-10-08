//
//  SimpleApp.swift
//  Simple
//
//  Created by Dr. Andreas Plagens on 07.10.21.
//

import SwiftUI

@main
struct SimpleApp: App {
    let game = model()
    var body: some Scene {
        WindowGroup {
            ContentView(game: game)
        }
    }
}
