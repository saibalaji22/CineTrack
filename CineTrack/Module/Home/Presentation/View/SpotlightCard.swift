//
//  SpotlightCard.swift
//  CineTrack
//
//  Created by Sai Balaji on 01/01/27.
//

import SwiftUI

struct SpotlightCard: View {
    var body: some View {
        ZStack(alignment:.bottom){
            LinearGradient(colors: [Color(hex: 0xF28BA8),Color(hex:0xC81E3A),Color(hex:0x3A0A2E )], startPoint: .top, endPoint: .bottom)
            HStack{
               
                VStack(alignment:.leading,spacing:10){
                    HStack(spacing: 12){
                        PillView(pillText: "8.7", imageName: "star.fill",textColor: Color.black, backgroundColor: Theme.gold, borderColor: nil,textFont: .system(size: 14.0))
                        PillView(pillText: "Sci-Fi", imageName: nil,textColor: Color.white, backgroundColor: Color.clear, borderColor: Color.white,textFont: .system(size: 14.0))
                        PillView(pillText: "2026", imageName: nil,textColor: Color.white, backgroundColor: Color.clear, borderColor: Color.white,textFont: .system(size: 14.0))
                    }
                    Text("Midnight City")
                        .foregroundStyle(Theme.textPrimary)
                        .bold()
                        .font(.system(size: 34))
                    Text("One night.One signal.No way back")
                        .foregroundStyle(Theme.textPrimary)
                }
                Spacer()
            }.padding()
        }.frame(height: 300).clipShape(RoundedRectangle(cornerRadius: 16.0))
    }
}

#Preview {
    SpotlightCard()
}
