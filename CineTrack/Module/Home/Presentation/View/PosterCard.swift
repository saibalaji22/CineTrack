//
//  PosterCard.swift
//  CineTrack
//
//  Created by Sai Balaji on 01/01/27.
//

import SwiftUI

struct PosterCard: View {
    let text: String
    
    var body: some View {
        ZStack{
            LinearGradient(
                colors: [Color(hex: 0x7FC8BC), Color(hex: 0x14586B), Color(hex: 0x082A3A)],
                startPoint: .top,
                endPoint: .bottom
            )
            VStack{
                HStack{
                    PillView(pillText: "8.8",imageName: "star.fill", textColor: Color.black, backgroundColor: Theme.gold,textFont: .system(size: 12.0))
                        
                    Spacer()
                }.padding()
                Spacer()
                HStack{
                    VStack(alignment: .leading){
                        Text(text)
                            .bold()
                            .font(.system(size: 15))
                            .foregroundStyle(.white)
                    }
                    Spacer()
                }.padding()
            }
        }.clipShape(RoundedRectangle(cornerRadius: 12)).aspectRatio(2 / 3, contentMode: .fit)
    }
}

#Preview {
    PosterCard(text: "The Last Signal")
}
