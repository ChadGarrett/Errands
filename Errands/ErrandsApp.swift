//
//  ErrandsApp.swift
//  Errands
//
//  Created by Chad Garrett on 2024/02/27.
//

import SwiftData
import SwiftUI

@main
struct ErrandsApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Errand.self)
    }
}
