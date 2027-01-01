//
//  HomeView.swift
//  CineTrack
//
//  Created by Sai Balaji on 01/01/27.
//

import SwiftUI

enum SegmentValues: String,CaseIterable{
    case movies = "Movies"
    case tvSeries = "TV Series"
}
struct HomeView: View {
    @Environment(\.horizontalSizeClass) private var sizeClass

    private var columns: [GridItem] {
        let count = sizeClass == .regular ? 5 : 3
        return Array(repeating: GridItem(.flexible(), spacing: Theme.gridGap), count: count)
    }
    @State private var selectedSegment = SegmentValues.movies
    var body: some View {
        ZStack{
            Theme.ink.ignoresSafeArea()
            ScrollView{
                VStack(spacing:12){
                    HStack{
                        VStack(alignment: .leading,spacing:8) {
                            Text("Cine Track")
                                .foregroundStyle(Theme.textPrimary)
                                .font(.system(size: 26))
                                .bold()
                            Text("What are we watching tonight?")
                                .foregroundStyle(Theme.textSecondary)
                                .font(.system(size: 18))
                        }.padding()
                        Spacer()
                    }
                    CustomSegmentView(segmentCases: SegmentValues.allCases,selectedValue: $selectedSegment)
                    Group{
                        SpotlightCard()
                    }
                    Group{
                        VStack{
                            HStack{
                                Text("Trending this week")
                                    .bold()
                                    .font(.system(size: 24))
                                    .foregroundStyle(Theme.textPrimary)
                                Spacer()
                            }
                            LazyVGrid(columns: columns) {
                                ForEach(1...6,id:\.self){ i in
                                    PosterCard(text: "The lanterns")
                                }
                            }
                        }
                    }
                   
                        
                }.padding(6)

            }
        }
        
    }
}

#Preview {
    HomeView()
}
