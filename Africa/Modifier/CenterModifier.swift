//
//  CenterModifier.swift
//  Africa
//
//  Created by Murad on 12/2/25.
//
import SwiftUI

struct CenterModifier : ViewModifier {
    func body( content : Content) -> some View {
        HStack{
            Spacer()
            content
            Spacer()
        }
    }
}
