//
//  PhotoPickerController.swift
//  Flowy
//
//  Created by Bensu Özyurt on 9.11.2025.
//

import Foundation
import SwiftUI
import CoreML
import Vision

struct PhotoPickerController : UIViewControllerRepresentable {
    let sourceType : UIImagePickerController.SourceType
    @Binding var image: UIImage? // We are going to take an image from another view and when the image change, so does this image
    @Binding var path : [Flower] // This is going to be the navigation path
    @Binding var flower : Flower?
    
    // MARK: Creating Coordinator
    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self) // parent is going to be PhotPickerController
    }
    
    // MARK: We need to make the picker in here
    func makeUIViewController(context: Context) -> some UIViewController {
        let picker = UIImagePickerController()
        picker.sourceType = sourceType
        picker.allowsEditing = false
        picker.delegate = context.coordinator
        if sourceType == .camera {
            picker.cameraDevice = .rear
        }
        return picker
    }
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {
    }
    
    func detect(ciImage: CIImage){
        guard let model = try? VNCoreMLModel(for: Flowers102Classifier().model) else {
            fatalError("Error Loading Flower Classification Model")
        }
        let request = VNCoreMLRequest(model: model) { request, error in
            guard let results = request.results as? [VNClassificationObservation] else {
                fatalError("Error Processing Classification Request")
            }
            if let firstResult = results.first {
                let name = firstResult.identifier.capitalized
                print("Flower Identified: \(name)")
                if let img = image {
                    flower = Flower(id: path.count + 1, name: name, description: "a beautiful flower", image: img)
                }
            }
                
        }
        let handler = VNImageRequestHandler(ciImage: ciImage)
        do {
            try handler.perform([request])
        }
        catch {
            print("Error: \(error)")
        }
        
    }
    
}


final class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
    let parent : PhotoPickerController
    
    init(parent: PhotoPickerController) {
        self.parent = parent
    }
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        guard let image = info[.originalImage] as? UIImage else{
            picker.dismiss(animated: true)
            return
        }
        parent.image = image
        guard let ciImage = CIImage(image: image) else { fatalError("Image couldn't be converted to CIImage") }
        parent.detect(ciImage: ciImage)
        parent.path.append(parent.flower!)
        picker.dismiss(animated: true)
    }
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true)
    }
}
