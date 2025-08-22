//
//  MenuItemView.swift
//  Errands
//
//  Created by Chad Garrett on 2024/02/27.
//

import SwiftUI

struct MenuItemView: View {
    var title: String
    var systemImage: String
    
    var body: some View {
            Label(title, systemImage: systemImage)
    }
}

#Preview {
    List {
        MenuItemView(title: "Add New Errand", systemImage: "plus")
        MenuItemView(title: "View All Errands", systemImage: "checklist.unchecked")
    }
}
