//
//  InicioView.swift
//  Practica3
//
//  Created by Fabiola Juárez Flores on 01/12/25.
//

import SwiftUI

struct InicioView: View {
    @StateObject var vm: GameViewModel
    
    var body: some View {
        
        GeometryReader { geo in
            
            ZStack {
                
                Image("wallpaper")
                    .resizable()
                    .scaledToFill()
                    //.frame(maxWidth: .infinity, maxHeight: .infinity)
                    //.clipped()      // recorta solo lo que sobresale
                    .frame(maxWidth: geo.size.width * 0.95)
                    .ignoresSafeArea()
                
                VStack{
                    Spacer()
                    
                    NavigationLink {
                        ObjetosView(vm: vm)
                            //.onAppear {
                                //vm.playSound("store")
                            //}
                    } label: {
                        Text("Empezar")
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.yellow)
                            .padding(.horizontal, 40)
                            .padding(.vertical, 12)
                            .background(Color.fondo.opacity(0.7))
                            .cornerRadius(15)
                    }
                    
                    Spacer().frame(height: 60)
                }//.padding(.bottom, 40)
                
            }
            .onAppear(){
                vm.playSound("intro") // intro.mp3
            }
            .onDisappear(){
                vm.stopSound()
            }
            
        }
        
    }// termina body
}

