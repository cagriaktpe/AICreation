//
//  PromptModel.swift
//  ImageGenerator
//
//  Created by Samet Çağrı Aktepe on 18.10.2024.
//

import Foundation

struct PromptModel: Identifiable {
    let id = UUID()
    let prompt: String
    let shape: PhotoShape
    let style: PhotoStyles
    
    static let examples: [PromptModel] = [
        PromptModel(prompt: "White hair, green eyes, middle ages, battlefield", shape: .portrait1, style: .cinematic),
        PromptModel(prompt: "Black hair, blue eyes, young, forest", shape: .portrait1, style: .cinematic),
        PromptModel(prompt: "Elsa", shape: .portrait1, style: .pixelArt),
        PromptModel(prompt: "Trump", shape: .portrait1, style: .cinematic),
        PromptModel(prompt: "Istanbul", shape: .landscape1, style: .cinematic),
        PromptModel(prompt: "Paris", shape: .landscape1, style: .cinematic),
        PromptModel(prompt: "Woman Tokyo", shape: .portrait1, style: .anime),
        PromptModel(prompt: "Men in London", shape: .square, style: .analogFilm),
        PromptModel(prompt: "Kaneki", shape: .portrait1, style: .anime),
        PromptModel(prompt: "Touka, Tokyo Ghoul", shape: .portrait1, style: .anime),
        PromptModel(prompt: "Eren and Mikasa, Attack on Titan", shape: .portrait1, style: .anime),
        PromptModel(prompt: "Cars", shape: .portrait1, style: .digitalArt)
    ]
    
    static func getRandomPrompt() -> PromptModel {
        return PromptModel.examples.randomElement()!
    }
}
