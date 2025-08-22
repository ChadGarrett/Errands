//
//  CompletedErrandListView.swift
//  Errands
//
//  Created by Chad Garrett on 2024/02/27.
//

import SwiftData
import SwiftUI

struct CompletedErrandListView: View {
    @Environment(\.modelContext) var modelContext
    
    @Query(filter: #Predicate<Errand> { errand in
        errand.completed == true
    }, sort: \Errand.dueDate) var errands: [Errand]
    
    var body: some View {
        VStack {
            if errands.isEmpty {
                ContentUnavailableView("No completed errands, yet!", systemImage: "rectangle.and.text.magnifyingglass")
            } else {
                List(errands, id: \.id) { errand in
                    ErrandListItemView(errand: errand)
                        .swipeActions(edge: .trailing) {
                            Button("Delete") {
                                modelContext.delete(errand)
                            }
                        }
                }
            }
        }
        .navigationTitle("Completed Errands")
    }
}

#Preview {
    
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Errand.self, configurations: config)
        return NavigationStack { CompletedErrandListView()
            .modelContainer(for: Errand.self) }
    } catch {
        return Text("Failed to create preview: \(error.localizedDescription)")
    }
}
