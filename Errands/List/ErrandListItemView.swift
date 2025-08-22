//
//  ErrandListItemView.swift
//  Errands
//
//  Created by Chad Garrett on 2024/02/27.
//

import SwiftUI
import SwiftData

struct ErrandListItemView: View {
    
    @Bindable var errand: Errand
    
    var body: some View {
        NavigationLink(value: errand) {
            HStack {
                Image(systemName: errand.priority.systemImage)
                    .font(.title2)
                    .foregroundStyle(errand.priority.color)
                
                VStack(alignment: .leading) {
                    Text(errand.title)
                        .font(.headline)
                    
                    if !errand.errandDescription.isEmpty {
                        Text(errand.errandDescription)
                            .font(.subheadline)
                    }
                    
                    Text("Due: " + errand.dueDate.formatted(date: .abbreviated, time: errand.allDayEvent ? .omitted : .shortened))
                        .font(.subheadline)
                    
                    if errand.completed, let completedDate = errand.completedDate {
                        Text("Completed: " + completedDate.formatted(date: .abbreviated, time: .shortened))
                            .font(.subheadline)
                    }
                }
                
                Spacer()
                
                Button(action: {
                    errand.toggleCompletion()
                }, label: {
                    HStack {
                        Image(systemName: errand.completed ? "checkmark.square" : "square")
                    }
                })
                .font(.title)
                .buttonStyle(.plain)
            }
        }
    }
}

#Preview {
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Errand.self, configurations: config)
        return List { ErrandListItemView(errand: .init(id: "1", title: "Collect Suit", errandDescription: "Fetch wedding suit from EuroSuit", dueDate: .now, allDayEvent: false, priority: .medium, completed: false)) }
            .modelContainer(container)
    } catch {
        return Text("Error creating the preview: \(error.localizedDescription)")
    }
}
