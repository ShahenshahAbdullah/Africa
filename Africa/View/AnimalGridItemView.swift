//
//  AnimalGridItemView.swift
//  Africa
//
//  Created by Murad on 11/5/25.
//

import SwiftUI

struct AnimalGridItemView: View {
    // MARK: PROPERTIES
    let animal: Animal
    // MARK: BODY
    
    var body: some View {
        Image(animal.image)
            .resizable()
            .scaledToFit()
            .cornerRadius(12)
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    let animals: [Animal] = Bundle.main.decode("animals.json")
    
    AnimalGridItemView(animal: animals[0])
        .padding()
}
