//
//  CarouselItemsContainerView.swift
//  CarouselAssignment
//
//  Created by Arun Rathore  on 31/10/25.
//

import SwiftUI

struct CarouselItemsContainerView<Content: View, Item>: View {
    let proxy: GeometryProxy
    let items: [Item]
    let currentIndex: Int
    let translation: CGFloat
    let itemSize: CGSize
    let content: (_ item: Item) -> Content
    
    var body: some View {
        let totalWidth = CGFloat(items.count) * (itemSize.width + CarouselConstants.spacing)
        
        HStack(alignment: .center, spacing: CarouselConstants.spacing) {
            ForEach(items.indices, id: \.self) { index in
                let scale = CarouselMathHelper.calculateScale(
                    index: index,
                    proxyWidth: proxy.size.width,
                    itemSize: itemSize,
                    spacing: CarouselConstants.spacing,
                    currentIndex: currentIndex,
                    translation: translation,
                    maxScale: CarouselConstants.maxScale
                )
                
                CarouselItemView(size: itemSize, scale: scale) {
                    content(items[index])
                }
            }
        }
        .frame(width: totalWidth, height: itemSize.height * CarouselConstants.maxScale, alignment: .leading)
        .offset(x: CarouselMathHelper.getCenterOffset(currentIndex: currentIndex, containerWidth: proxy.size.width, itemSize: itemSize, spacing: CarouselConstants.spacing))
        .offset(x: translation)
        .animation(.spring(response: 0.35, dampingFraction: 0.8), value: currentIndex)
        .animation(.interactiveSpring(response: 0.25, dampingFraction: 0.9), value: translation)
    }
}
