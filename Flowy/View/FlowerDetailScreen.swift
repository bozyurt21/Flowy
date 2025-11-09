//
//  FlowerDetailScreen.swift
//  Flowy
//
//  Created by Bensu Özyurt on 9.11.2025.
//

import SwiftUI
import UIKit

struct FlowerDetailScreen: View {
    @Binding var image: UIImage?
    var imageTitle: String
    var imageDescription: String
    
    var body: some View {
        ZStack {
            Color.green.opacity(0.2)
            VStack {
                if let img = image {
                    Image(uiImage: img)
                        .resizable()
                        .padding(20)
                        .scaledToFit()
                        .frame(alignment: .center)
                }
                
                Text(imageTitle)
                    .font(.title)
                    .bold()
                    .padding()
                Text(imageDescription)
            }
        }.ignoresSafeArea(.all)
    }
}
/*
#Preview {
    @Previewable @State var image = UIImage(systemName: "apple.meditate")!
    FlowerDetailScreen(image: $image, imageTitle: "Daisy", imageDescription: "A beautiful flower")
}*/
