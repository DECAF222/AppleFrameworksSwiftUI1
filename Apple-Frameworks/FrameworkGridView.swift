//
//  FrameworkGridView.swift
//  Apple-Frameworks
//
//  Created by Nitish M on 23/10/25.
//

import SwiftUI

struct FrameworkGridView: View {
    
    @StateObject var viewModel = FrameworkGridviewModel()
    
    let columns : [GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    var body: some View {
        NavigationView{
            ScrollView{
                LazyVGrid(columns: columns){
                    ForEach(MockData.frameworks){ framework in
                        FrameworkTitileView(framework:  framework)
                            .onTapGesture {
                                viewModel.selectedFramework = framework
                            }
                    }
                }
            }
            .navigationTitle(Text("Frameworks"))
            .sheet(isPresented: $viewModel.isShowingDetailedView){
                DetailedView(isShowingDetailedView: $viewModel.isShowingDetailedView, framework: viewModel.selectedFramework!)
            }
        }
    }
}
 
#Preview {
    FrameworkGridView()
}


struct FrameworkTitileView: View{

    let framework: Framework
    
    var body : some View {
        VStack{
            Image(framework.imageName)
                .resizable()
                .frame(width: 90, height: 90)

            Text(framework.name)
                .font(.title2)
                .fontWeight(.semibold)
                .scaledToFit()
                .minimumScaleFactor(0.5)
                .foregroundColor(Color(.label))
        }
        .padding()
    }
}
