//
//  DetailedView.swift
//  Apple-Frameworks
//
//  Created by Nitish M on 23/10/25.
//

import SwiftUI

struct DetailedView: View {
    
    @Binding var isShowingDetailedView: Bool
    var framework: Framework
    
    var body: some View {
        VStack{
            HStack{
                Spacer()
                Button{
                    isShowingDetailedView = false
                }
                label: {
                    Image(systemName: "xmark")
                        .foregroundColor(Color(.label))
                        .imageScale(.large)
                        .frame(width: 24, height: 24)
                }
            }
            .padding()
            Spacer()
            FrameworkTitileView(framework: framework)
            Text(framework.description)
                .font(.body)
                .padding()
            Spacer()
            ButtonUI(URLs :framework.urlString ,title: "Learn More") // add this for own browser URLs: framework.urlString,
            
        }
    }
}

