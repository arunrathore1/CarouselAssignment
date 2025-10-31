//
//  ContentView.swift
//  CarouselAssignment
//
//  Created by Arun Rathore  on 31/10/25.
//
import SwiftUI

struct ContentView: View {
    
    @State var imageNames = ["1", "2", "3", "4"]
    let itemSize: CGSize = CGSize(width: 250, height: 250)
    
    private enum Constants {
        static let verticalPadding: CGFloat = 20
        static let cornerRadius: CGFloat = 18
        static let navigationTitle: String = "Carousel"
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                CarouselView(items: $imageNames, itemSize: self.itemSize) { item in
                    Image(item)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .clipShape(RoundedRectangle(cornerRadius: Constants.cornerRadius))
                }
                .padding(.vertical, Constants.verticalPadding)
            }
            .navigationTitle(Constants.navigationTitle)
        }
    }
}

#Preview {
    ContentView()
}

