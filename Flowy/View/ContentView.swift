//
//  ContentView.swift
//  Flowy
//
//  Created by Bensu Özyurt on 9.11.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var path: [Flower] = []
    @State private var isShowingPicker: Bool = false
    @State private var selectedImage: UIImage?
    @State private var flower : Flower?
    var body: some View {
        NavigationStack(path: $path) {
            List {
                Text("Hello World!")
            }
            .navigationTitle(Text("Flowy"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: takePicture) {
                        Image(systemName: "camera.circle")
                            .foregroundStyle(.black)
                            .frame(width: 40, height: 40)
                            .background(Color.green.opacity(0.4))
                            .cornerRadius(25)
                        
                    }
                }
            }
            .sheet(isPresented: $isShowingPicker) {
                PhotoPickerController(sourceType: .camera, image: $selectedImage, path: $path, flower: $flower)
            }
            .navigationDestination(for: Flower.self, destination: {flower in
                FlowerDetailScreen(image: $selectedImage, imageTitle: flower.name, imageDescription: "It is a beautiful flower.")
            })
   
            }
        }
    func takePicture() {
        isShowingPicker = true
    }
}

#Preview {
    ContentView()
}
