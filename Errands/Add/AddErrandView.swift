//
//  AddErrandView.swift
//  Errands
//
//  Created by Chad Garrett on 2024/02/27.
//

import SwiftData
import SwiftUI

struct AddErrandView: View {
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    @Bindable var errand: Errand
    
    @AppStorage("errandDefaultAllDay")
    private var errandDefaultAllDay: Bool = true
    
    var body: some View {
        Form {
            TextField("Title", text: $errand.title)
                .font(.headline)
            
            TextField("Description", text: $errand.errandDescription)
                .font(.subheadline)
            
            DatePicker("Due Date", selection: $errand.dueDate, displayedComponents: .date)
                .datePickerStyle(.graphical)
            
            Toggle(isOn: $errand.allDayEvent) {
                Text("All Day Event")
            }
            
            DatePicker("Due Time", selection: $errand.dueDate, displayedComponents: .hourAndMinute)
                .disabled(errand.allDayEvent)
            
            Picker("Priority", selection: $errand.priority) {
                ForEach(ErrandPriority.allCases, id: \.self) {
                    Label($0.rawValue.capitalized, systemImage: $0.systemImage)
                }
            }
        }
        .scrollDismissesKeyboard(.immediately)
        .navigationTitle("Add Errand")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            Button("Save") {
                modelContext.insert(errand)
                dismiss()
            }
        }
        .onAppear {
            UIDatePicker.appearance().minuteInterval = 15
            errand.allDayEvent = errandDefaultAllDay
        }
    }
}

#Preview {
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Errand.self, configurations: config)
        return NavigationStack { AddErrandView(errand: .init(id: "1", title: "Collect Suit", errandDescription: "Fetch wedding suit from EuroSuit", dueDate: .now, allDayEvent: false, priority: .medium, completed: false)) }
            .modelContainer(container)
    } catch {
        return Text("Error creating the preview: \(error.localizedDescription)")
    }
}
