//
//  ContentView.swift
//  Errands
//
//  Created by Chad Garrett on 2024/02/27.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink(value: "new") {
                    MenuItemView(title: "Add New Errand", systemImage: "plus")
                }
                
                NavigationLink(value: "list") {
                    MenuItemView(title:"View All Errands", systemImage: "checklist.unchecked")
                        .badgeProminence(.increased)
                }
                
                NavigationLink(value: "list-complete") {
                    MenuItemView(title: "Completed Errands", systemImage: "checklist.checked")
                }
                
                NavigationLink(value: "settings") {
                    MenuItemView(title: "Settings", systemImage: "gear")
                }
            }
            .navigationDestination(for: String.self) { destination in
                switch destination {
                case "new":
                    AddErrandView(errand: .new())
                    
                case "list":
                    ErrandListView()
                    
                case "list-complete":
                    CompletedErrandListView()
                    
                case "settings":
                    SettingsView()
                    
                default:
                    Text("Unimplemented")
                }
            }
            .navigationDestination(for: Errand.self) { errand in
                AddErrandView(errand: errand)
            }
            .navigationTitle("Errands")
        }
    }
}

#Preview {
    NavigationStack { ContentView() }
}
