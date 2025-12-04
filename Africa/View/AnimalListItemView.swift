//
//  AnimalListItemView.swift
//  Africa
//
//  Created by Murad on 8/25/25.
//

import SwiftUI

struct AnimalListItemView: View {
    // MARK: PROPERTIES
    let animal : Animal
    // MARK: BODY
    var body: some View {
        
        
      
        
        
        HStack(alignment:.center, spacing: 16) {
            Image (animal.image)
                .resizable()
                .scaledToFill()
                .frame(width:90,height: 90)
                .clipShape(
                    RoundedRectangle(cornerRadius: 12)
                )
            VStack {
                Text(animal.name)
                    .font(.title2)
                    .fontWeight(.heavy)
                    .foregroundColor(.accentColor)
                Text(animal.headline)
                    .font(.footnote)
                    .multilineTextAlignment(.leading)
                    .lineLimit(2)
                    .padding(.trailing,8)
            }// VSTARCK
        }// HSTACK
    }
}

// MARK: PREVIEW


#Preview(traits: .sizeThatFitsLayout) {
    let animals: [Animal] = Bundle.main.decode("animals.json")
    
    AnimalListItemView(animal: animals[1])
        .padding()
}
