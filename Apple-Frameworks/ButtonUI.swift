//
//  ButtonUI.swift
//  Apple-Frameworks
//
//  Created by Nitish M on 23/10/25.
//

import SwiftUI


struct ButtonUI: View {
    
    @Environment(\.openURL) private var openURL
    let URLs: String?
    let title: String
    var body: some View {
        Button {
            if let url = URL(string: URLs ?? "https://www.google.com") {
                openURL(url)
            }
            
        }
        label: {
            Text(title)
                .fontWeight(.semibold)
                .frame(width: 280, height: 50)
                .background(.red)
                .foregroundColor(.white)
                .cornerRadius(10)
        }
    }
}
#Preview {
    ButtonUI(URLs : "https://www.google.com", title: "Learn More") // add this for own browser URLs: "https://www.google.com",
}
