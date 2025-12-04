//
//  InsetFactView.swift
//  Africa
//
//  Created by Murad on 9/1/25.
//

import SwiftUI

struct InsetFactView: View {
    // MARK: PROPERTIES
    let animal: Animal
    // MARK: BODY
    var body: some View {
        GroupBox {
            TabView {
                ForEach(animal.fact,id: \.self) { item in
                    Text(item)
                }
            } //: tabview
            .tabViewStyle(PageTabViewStyle())
            .frame(minHeight:148,idealHeight: 168,maxHeight: 180)
        }// group box
    }
}
// MARK: PREVIEW
let animals:[Animal] = Bundle.main.decode("animals.json")
#Preview (traits: .sizeThatFitsLayout){
    let animals:[Animal] = Bundle.main.decode("animals.json")
   
    InsetFactView(animal: animals[0])
        .padding()
}

