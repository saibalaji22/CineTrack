//
//  PillView.swift
//  CineTrack
//
//  Created by Sai Balaji on 01/01/27.
//

import SwiftUI

struct PillView: View {
    var pillText: String
    var imageName: String?
    var textColor: Color
    var backgroundColor: Color
    var borderColor: Color?
    var textFont: Font
    var body: some View {
        HStack(spacing:12){
            if let imageName{
                Image(systemName: imageName)
            }
            Text(pillText)
                .bold()
                .font(textFont)
                .foregroundStyle(textColor)
        }.frame(minWidth: 60).padding(2).background(backgroundColor).clipShape(Capsule()).overlay {
            Capsule().stroke(borderColor ?? Color.clear,lineWidth: 1.0)
        }
    }
}

#Preview {
    PillView(pillText:"8.7",imageName: "star.fill",textColor: Color.black,backgroundColor: Theme.gold,borderColor: nil,textFont: .system(size:12.0))
}
