//
//  CarouselContentView.swift
//  CarouselAssignment
//
//  Created by Arun Rathore  on 31/10/25.
//

import SwiftUI

struct CarouselContentView<Content: View, Item>: View {
    @Binding var items: [Item]
    @Binding var currentIndex: Int
    @GestureState private var translation: CGFloat = 0
    
    let itemSize: CGSize
    let content: (_ item: Item) -> Content
    
    var body: some View {
        GeometryReader { proxy in
            CarouselItemsContainerView(
                proxy: proxy,
                items: items,
                currentIndex: currentIndex,
                translation: translation,
                itemSize: itemSize,
                content: content
            )
            .gesture(
                CarouselGestureHandler.dragGesture(
                    translation: _translation,
                    currentIndex: $currentIndex,
                    itemSize: itemSize,
                    itemCount: items.count
                )
            )
        }
    }
}
