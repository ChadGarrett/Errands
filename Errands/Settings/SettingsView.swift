//
//  SettingsView.swift
//  Errands
//
//  Created by Chad Garrett on 2024/02/27.
//

import SwiftData
import SwiftUI

struct SettingsView: View {
    @Environment(\.modelContext) var modelContext
    
    @AppStorage("errandDefaultAllDay")
    private var errandDefaultAllDay: Bool = true
    
    @State private var dispayDeleteDatabaseConfirmation = false
    
    var body: some View {
        List {
            Section("Defaults") {            
                Toggle(isOn: $errandDefaultAllDay) {
                    Text("Errands default to all day task")
                }
            }
            
            Section("Data") {
                Button("Clear database") {
                    dispayDeleteDatabaseConfirmation.toggle()
                }
            }
        }
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $dispayDeleteDatabaseConfirmation) {
            ConfirmationView(confirmAction: clearDatabase)
                .presentationBackground(.clear)
        }
        //        .alert("Are you sure you want to delete all data?", isPresented: $dispayDeleteDatabaseConfirmation) {
        //            Button("Cancel", role: .cancel, action: {})
        //            Button("Confirm") {
        //                clearDatabase()
        //            }
        //        }
    }
    
    func clearDatabase() {
        do {
            try modelContext.delete(model: Errand.self)
        } catch {
            print("Failed to clear database.")
        }
    }
}

#Preview {
    SettingsView()
}
