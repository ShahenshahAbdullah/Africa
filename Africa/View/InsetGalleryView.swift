//
//  InsetGalleryView.swift
//  Africa
//
//  Created by Murad on 8/31/25.
//

import SwiftUI

struct InsetGalleryView: View {
    // MARK: PROPERTIES
    let animal: Animal
    // MARK: BODY
    var body: some View {
        ScrollView( .horizontal,showsIndicators:false) {
            HStack (alignment: .center, spacing: 15){
                ForEach(animal.gallery,id:\.self) { item in
                    Image(item)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 200)
                        .cornerRadius(12)
                }// loop
            }
        }// HSTACK
    }// scroll
}
// MARK: PREVIEW

#Preview (traits: .sizeThatFitsLayout){
    let animals: [Animal] = Bundle.main.decode("animals.json")
    InsetGalleryView(animal: animals[0])
        .padding()
        
    
}
