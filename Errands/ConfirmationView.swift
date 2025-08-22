//
//  ConfirmationView.swift
//  Errands
//
//  Created by Chad Garrett on 2024/02/28.
//

import SwiftUI

struct ConfirmationView: View {
    @Environment(\.dismiss) private var dismiss
    var confirmAction: () -> Void
    
    var body: some View {
        GeometryReader { metrics in
            
            ZStack {
                Color.clear
                    .edgesIgnoringSafeArea(.all)
                
                VStack {
                    Image(systemName: "questionmark.diamond.fill")
                        .font(.largeTitle)
                        .foregroundStyle(.orange)
                    
                    Text("Are you sure that you want to clear all data from the database?")
                    
                    HStack {
                        Button("Cancel", role: .destructive) {
                            dismiss()
                        }
                        .buttonStyle(.borderedProminent)
                        
                        Spacer()
                        
                        Button("Confirm") {
                            confirmAction()
                            dismiss()
                        }
                        .buttonStyle(.borderedProminent)
                    }
                }
                .padding()
                .background(.ultraThinMaterial)
                .frame(maxWidth: metrics.size.width * 0.8)
                .clipShape(.rect(cornerRadius: 20))
                
            }
        }
    }
}

#Preview {
    ConfirmationView(confirmAction: {})
}
