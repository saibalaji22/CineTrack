//
//  CustomSegmentView.swift
//  CineTrack
//
//  Created by Sai Balaji on 01/01/27.
//

import SwiftUI

struct CustomSegmentView: View {
    var segmentCases: [SegmentValues]
    @Binding var selectedValue: SegmentValues
    var body: some View {
        
            
            HStack(spacing: 18){
                ForEach(segmentCases,id:\.self){ segmentValue in
                    Button {
                        selectedValue = segmentValue
                        print(segmentValue)
                    } label: {
                        Text(segmentValue.rawValue.uppercased())
                            .bold()
                            .padding(12)
                            .frame(maxWidth: .infinity)
                            .foregroundStyle(selectedValue == segmentValue ? .white : Theme.textSecondary)
                            .background(selectedValue == segmentValue ? .red : Theme.surface)
                            .clipShape(Capsule())
                            
                    }
                    
                }
            }.background(Theme.surface).clipShape(Capsule())
        
       
    }
}

#Preview {
    CustomSegmentView(segmentCases: SegmentValues.allCases,selectedValue: .constant(.movies))
}
