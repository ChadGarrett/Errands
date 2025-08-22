//
//  ErrandListView.swift
//  Errands
//
//  Created by Chad Garrett on 2024/02/27.
//

import SwiftData
import SwiftUI

struct ErrandListView: View {
    @Environment(\.modelContext) var modelContext
    
    @Query(filter: #Predicate<Errand> { errand in
        errand.completed == false
    }, sort: \Errand.dueDate) var errands: [Errand]
    
    private let calendar = Calendar.current
    
    @State private var todayExpanded: Bool = true
    @State private var tomorrowExpanded: Bool = true
    
    private var overdueErrands: [Errand] {
        return errands.filter { errand in
            let result = calendar.compare(errand.dueDate, to: .now, toGranularity: .day)
            return result == .orderedAscending
        }
    }
    
    private var todaysErrands: [Errand] {
        return errands.filter { calendar.isDateInToday($0.dueDate) }
    }
    
    private var tomorrowsErrands: [Errand] {
        return errands.filter { calendar.isDateInTomorrow($0.dueDate) }
    }
    
    private var futureErrands: [Errand] {
        return errands.filter { $0.dueDate > calendar.date(byAdding: .day, value: 2, to: .now)! }
    }
    
    var body: some View {
        VStack {
            if errands.isEmpty {
                ContentUnavailableView("No errands, yet!", systemImage: "rectangle.and.text.magnifyingglass")
            } else {
                List {
                    if !overdueErrands.isEmpty {
                        Section("Overdue") {
                            ForEach(overdueErrands, id: \.id) { errand in
                                ErrandListItemView(errand: errand)
                                    .swipeActions(edge: .trailing) {
                                        Button("Delete") {
                                            modelContext.delete(errand)
                                        }
                                    }
                            }
                        }
                    }
                    
                    if !todaysErrands.isEmpty {
                        Section("Today") {
                            ForEach(todaysErrands, id: \.id) { errand in
                                ErrandListItemView(errand: errand)
                                    .swipeActions(edge: .trailing) {
                                        Button("Delete") {
                                            modelContext.delete(errand)
                                        }
                                    }
                            }
                        }
                    }
                    
                    if !tomorrowsErrands.isEmpty {
                        Section("Tomorrow") {
                            ForEach(tomorrowsErrands, id: \.id) { errand in
                                ErrandListItemView(errand: errand)
                                    .swipeActions(edge: .trailing) {
                                        Button("Delete") {
                                            modelContext.delete(errand)
                                        }
                                    }
                            }
                        }
                    }
                    
                    if !futureErrands.isEmpty {
                        Section("Future") {
                            ForEach(futureErrands, id: \.id) { errand in
                                ErrandListItemView(errand: errand)
                                    .swipeActions(edge: .trailing) {
                                        Button("Delete") {
                                            modelContext.delete(errand)
                                        }
                                    }
                            }
                        }
                    }
                }
                .listStyle(.inset)
            }
        }
        .navigationTitle("Errands")
        .toolbar {
            NavigationLink("Add", value: "new")
        }
    }
}

#Preview {
    
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Errand.self, configurations: config)
        return NavigationStack { ErrandListView()
            .modelContainer(for: Errand.self) }
    } catch {
        return Text("Failed to create preview: \(error.localizedDescription)")
    }
}
