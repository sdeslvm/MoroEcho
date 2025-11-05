//
//  MoroEchoApp.swift
//  MoroEcho

import SwiftUI

@main
struct MoroEchoApp: App {
    @UIApplicationDelegateAdaptor(MoroEchoAppDelegate.self) private var appDelegate
    var body: some Scene {
        WindowGroup {
            MoroEchoGameInitialView()
        }
    }
}
