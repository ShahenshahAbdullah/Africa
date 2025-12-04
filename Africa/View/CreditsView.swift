//
//  CreditsView.swift
//  Africa
//
//  Created by Murad on 12/2/25.
//

import SwiftUI

struct CreditsView: View {
    var body: some View {
        VStack {
            Image ("compass")
                .resizable()
                .scaledToFit()
                .frame(width: 128,height: 128)
            Text("""
    Copyright © Shahenshah Abdullah
    All right reserved
    Better Apps ♡ Less Code
""")
            .font(.footnote)
            .multilineTextAlignment(.center)
        }//: Vstack
        .padding()
        .opacity(0.4)
    }
}

#Preview (traits: .sizeThatFitsLayout){
    CreditsView()
        .padding()
}
