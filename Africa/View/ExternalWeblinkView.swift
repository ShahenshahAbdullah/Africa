//
//  ExternalWeblinkView.swift
//  Africa
//
//  Created by Murad on 9/2/25.
//

import SwiftUI

struct ExternalWeblinkView: View {
    // MARK: PROPERTIES
    let animal: Animal
    // MARK: BODY
    var body: some View {
       Group {
            HStack {
                Image(systemName: "globe")
                Text("Wikipedia!")
                Spacer()
                Group{
                    Image(systemName: "arrow.up.right.square")
                    Link(
                        animal.name,destination: (URL(string: animal.link) ?? URL(string: "https://wikipedia.org"))!
                    )
                }
                .foregroundColor(.accentColor)
            }// HStack
        }// box
    }
}

// MARK: PREVIEW
#Preview (traits: .sizeThatFitsLayout){
    let animals : [Animal] = Bundle.main.decode("animals.json")
    ExternalWeblinkView(animal: animals[0])
        .padding()
}
