//
//  CarouselItemView.swift
//  CarouselAssignment
//
//  Created by Arun Rathore  on 31/10/25.
//

import SwiftUI

struct CarouselItemView<Content: View>: View {
    let content: Content
    let size: CGSize
    let scale: CGFloat
    
    init(size: CGSize, scale: CGFloat, @ViewBuilder content: () -> Content) {
        self.size = size
        self.scale = scale
        self.content = content()
    }
    
    var body: some View {
        VStack {
            content
                .frame(width: size.width)
        }
        .frame(width: size.width, height: size.height)
        .clipShape(RoundedRectangle(cornerRadius: CarouselConstants.cornerRadius))
        .scaleEffect(scale)
        .zIndex(Double(scale))
    }
}
