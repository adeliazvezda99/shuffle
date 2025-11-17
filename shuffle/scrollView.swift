//
//  scrollView.swift
//  shuffle
//
//  Created by Adeliia Gimadieva on 14/11/25.
//

import SwiftUI

struct shuffleView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 0) {
                    // First video
                    shuffleCell(videoIndex: 0)
                        .containerRelativeFrame([.horizontal, .vertical])
                    
                    // Second video
                    shuffleCell(videoIndex: 1)
                        .containerRelativeFrame([.horizontal, .vertical])
                }
                .scrollTargetLayout()
            }
            .scrollTargetBehavior(.paging)
            .ignoresSafeArea()
        }
    }
}

#Preview {
    shuffleView()
}
