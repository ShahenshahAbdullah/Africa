//
//  AnimalDetailView.swift
//  Africa
//
//  Created by Murad on 8/28/25.
//

import SwiftUI

struct AnimalDetailView: View {
    //MARK: PROPERTIES
    let animal: Animal
    
    //MARK: BODY
    var body: some View {
        ScrollView (.vertical, showsIndicators: false){
            VStack (alignment: .center,spacing: 20) {
                // HERO IMAGE
                Image(animal.image)
                    .resizable()
                    .scaledToFit()
                // TITLE
                Text(animal.name.uppercased())
                    .font(.largeTitle)
                    .fontWeight(.heavy)
                    .multilineTextAlignment(.center)
                    .padding(.vertical,8)
                    .foregroundColor(.primary)
                    .background(
                        Color.accentColor
                            .frame(height:6)
                            .offset(y:24)
                        
                    )
                
                // HEADLINE
                Text(animal.headline)
                    .font(.headline)
                    .multilineTextAlignment(.leading)
                    .foregroundColor(.accentColor)
                    .padding(.horizontal)
                // GALLERY
                
                Group{
                    HeadingView(
                        headingImage: "photo.rectangle.angled", headingText: "Wilderness in pictures"
                    )
                    InsetGalleryView(animal: animal)
                }.padding(.horizontal)
                
                // FACTS
                
                Group{
                    HeadingView(headingImage: "questionmark.circle", headingText: "Did you know?")
                    InsetFactView(animal: animal)
                }
                
                // DESCRIPTIONS
                
                Group {
                    HeadingView(headingImage: "info.circle", headingText: "All about \(animal.name)")
                    Text(animal.description)
                        .multilineTextAlignment(.leading)
                        .layoutPriority(1)
                }
                .padding(.horizontal)
                
                // MAP
                
                Group{
                    HeadingView(headingImage: "map", headingText: "national parks")
                    InsetMapView()
                }
                .padding(.horizontal)
                
                // LINK
                
                Group{
                    HeadingView(headingImage: "books.vertical", headingText: "Learn More")
                    ExternalWeblinkView(animal: animal)
                }
            
            } // vSTACK
            .navigationBarTitle ("Learn about \(animal.name)" ,
                displayMode: .inline)
            
        }// SCROLLVIEW
      
    }
}

// MARK: PREVIEW
#Preview {
    let animals : [Animal] = Bundle.main.decode("animals.json")
    AnimalDetailView(animal: animals[0])
   
}
