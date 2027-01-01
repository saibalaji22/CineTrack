//
//  PosterCard.swift
//  CineTrack
//
//  Created by Sai Balaji on 01/01/27.
//

import SwiftUI

struct PosterCard: View {
   
    let movieEntity: MovieEntity
    var body: some View {
        ZStack{
            
            AsyncImage(url: URL(string: movieEntity.posterImagePath)) { image  in
                image.image?.resizable()
                
            }
            LinearGradient(
                colors: [Color.clear, Color.clear, Color.black],
                startPoint: .top,
                endPoint: .bottom
            )
            
            VStack{
                HStack{
                    PillView(pillText: String(format:"%.1f",movieEntity.rating),imageName: "star.fill", textColor: Color.black, backgroundColor: Theme.gold,textFont: .system(size: 12.0))
                        
                    Spacer()
                }.padding()
                Spacer()
                HStack{
                    VStack(alignment: .leading){
                        Text(movieEntity.title)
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

//#Preview {
//    PosterCard(text: "The Last Signal")
//}
