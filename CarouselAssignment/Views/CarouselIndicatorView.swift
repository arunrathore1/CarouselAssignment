//
//  CarouselIndicatorView.swift
//  CarouselAssignment
//
//  Created by Arun Rathore  on 31/10/25.
//

import SwiftUI

enum CarouselConstants {
    static let spacing: CGFloat = 0
    static let maxScale: CGFloat = 1.2
    static let cornerRadius: CGFloat = 18
    static let indicatorSpacing: CGFloat = 8
    static let indicatorSize: CGFloat = 8
    static let indicatorScale: CGFloat = 1.3
    static let indicatorAnimationDuration: Double = 0.3
    static let bottomPadding: CGFloat = 20
}

struct CarouselIndicatorView: View {
    let count: Int
    let currentIndex: Int
    
    var body: some View {
        HStack(spacing: CarouselConstants.indicatorSpacing) {
            ForEach(0..<count, id: \.self) { index in
                Circle()
                    .fill(getIndicatorColor(isSelected: index == currentIndex))
                    .frame(width: CarouselConstants.indicatorSize, height: CarouselConstants.indicatorSize)
                    .scaleEffect(index == currentIndex ? CarouselConstants.indicatorScale : 1.0)
                    .animation(.easeInOut(duration: CarouselConstants.indicatorAnimationDuration), value: currentIndex)
            }
        }
        .frame(height: 12)
    }
    
    private func getIndicatorColor(isSelected: Bool) -> Color {
        isSelected ? .gray : Color(red: 0.9, green: 0.9, blue: 0.9)
    }
}
