//
//  CarouselMathHelper.swift
//  CarouselAssignment
//
//  Created by Arun Rathore  on 31/10/25.
//

import Foundation

struct CarouselMathHelper {
    static func calculateScale(index: Int, proxyWidth: CGFloat, itemSize: CGSize, spacing: CGFloat, currentIndex: Int, translation: CGFloat, maxScale: CGFloat) -> CGFloat {
        let position = CGFloat(index) * (itemSize.width + spacing)
        let scrollOffset = -CGFloat(currentIndex) * (itemSize.width + spacing) + translation
        let centerX = proxyWidth / 2
        let cardCenter = position + (itemSize.width / 2) + scrollOffset + centerX - (itemSize.width / 2)
        let distance = abs(cardCenter - centerX)
        return max(1.0, maxScale - (distance / proxyWidth) * 0.7)
    }

    static func getCenterOffset(currentIndex: Int, containerWidth: CGFloat, itemSize: CGSize, spacing: CGFloat) -> CGFloat {
        let itemWidth = itemSize.width
        let width = itemWidth + spacing
        let xOffset = -CGFloat(currentIndex) * width
        let centerOffset = containerWidth / 2 - itemWidth / 2
        return xOffset + centerOffset
    }
}
