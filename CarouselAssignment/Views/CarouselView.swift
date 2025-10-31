//
//  CarouselView.swift
//  CarouselAssignment
//
//  Created by Arun Rathore  on 31/10/25.
//

import SwiftUI

struct CarouselView<Content: View, Item>: View {
    @Binding var items: [Item]
    @State private var currentIndex: Int = 0
    @ViewBuilder var content: (_ item: Item) -> Content
    
    private let itemSize: CGSize
    
    init(items: [Item], itemSize: CGSize, @ViewBuilder content: @escaping (_ item: Item) -> Content) {
        self._items = .constant(items)
        self.itemSize = itemSize
        self.content = content
    }
    
    init(items: Binding<[Item]>, itemSize: CGSize, @ViewBuilder content: @escaping (_ item: Item) -> Content) {
        self._items = items
        self.itemSize = itemSize
        self.content = content
    }
    
    var body: some View {
        VStack(spacing: 8) {
            CarouselContentView(items: $items, currentIndex: $currentIndex, itemSize: itemSize, content: content)
            CarouselIndicatorView(count: items.count, currentIndex: currentIndex)
        }
        .frame(height: (itemSize.height * CarouselConstants.maxScale) + CarouselConstants.bottomPadding)
    }
}
