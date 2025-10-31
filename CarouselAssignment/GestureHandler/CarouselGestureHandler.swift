//
//  CarouselGestureHandler.swift
//  CarouselAssignment
//
//  Created by Arun Rathore  on 31/10/25.
//

import SwiftUI

struct CarouselGestureHandler {
    static func dragGesture(
        translation: GestureState<CGFloat>,
        currentIndex: Binding<Int>,
        itemSize: CGSize,
        itemCount: Int) -> some Gesture {
            DragGesture()
                .updating(translation) { value, state, _ in
                    state = value.translation.width
                }
                .onEnded { value in
                    let threshold = itemSize.width / 3
                    let drag = value.translation.width
                    var newIndex = currentIndex.wrappedValue
                    
                    if drag < -threshold {
                        newIndex = min(currentIndex.wrappedValue + 1, itemCount - 1)
                    } else if drag > threshold {
                        newIndex = max(currentIndex.wrappedValue - 1, 0)
                    }
                    
                    withAnimation(.spring(response: 0.45, dampingFraction: 0.8)) {
                        currentIndex.wrappedValue = newIndex
                    }
                }
        }
}
