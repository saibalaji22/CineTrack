//
//  SpotlightCard.swift
//  CineTrack
//
//  Created by Sai Balaji on 01/01/27.
//

import SwiftUI

struct SpotlightCard: View {
    let movieEntity: MovieEntity
    var body: some View {
        ZStack(alignment:.bottom){
            AsyncImage(url: URL(string: movieEntity.posterImagePath)) { image  in
                image.image?.resizable()
            }
            LinearGradient(colors: [Color.clear,Color.black], startPoint: .top, endPoint: .bottom)
            HStack{
               
                VStack(alignment:.leading,spacing:10){
                    HStack(spacing: 12){
                        PillView(pillText: String(format:"%.1f",movieEntity.rating), imageName: "star.fill",textColor: Color.black, backgroundColor: Theme.gold, borderColor: nil,textFont: .system(size: 14.0))
                        PillView(pillText: "Sci-Fi", imageName: nil,textColor: Color.white, backgroundColor: Color.clear, borderColor: Color.white,textFont: .system(size: 14.0))
                        PillView(pillText: "\(movieEntity.releaseYear)", imageName: nil,textColor: Color.white, backgroundColor: Color.clear, borderColor: Color.white,textFont: .system(size: 14.0))
                    }
                    Text(movieEntity.title)
                        .foregroundStyle(Theme.textPrimary)
                        .bold()
                        .font(.system(size: 34))
                    Text(movieEntity.movieDescription)
                        .lineLimit(4)
                        .foregroundStyle(Theme.textPrimary)
                }
                Spacer()
            }.padding()
        }.frame(height: 450).clipShape(RoundedRectangle(cornerRadius: 16.0))
    }
}

//#Preview {
//    SpotlightCard()
//}
