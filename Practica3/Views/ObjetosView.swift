//
//  ObjetosView.swift
//  Practica3
//
//  Created by Fabiola Juárez Flores on 01/12/25.
//

import SwiftUI

struct ObjetosView: View {
    @ObservedObject var vm: GameViewModel
    
    // lista de Objetos
    let objetos: [Objeto] = [
        Objeto(nombre: "Bomba", imagen: "bomba"),
        Objeto(nombre: "Boomerang", imagen: "boomerang"),
        Objeto(nombre: "Espada", imagen: "espada"),
        Objeto(nombre: "Flechas", imagen: "flechas"),
        Objeto(nombre: "Mazo", imagen: "mazo"),
        Objeto(nombre: "Resortera", imagen: "resortera")
    ]
    
    var body: some View {
        
        VStack(spacing: 12){
                    
            GroupBox {
                HStack(spacing: 12){
                    Image("wizard")
                        .resizable()
                        .frame(width: 80, height: 80)
                        .scaledToFit()
                    
                    Text("It's dangerous to go alone take this")
                        .foregroundStyle(.yellow)
                        .font(.headline)
                        .multilineTextAlignment(.leading)
                }.padding(8)
            }.background(Color.black.opacity(0.1)).cornerRadius(12)
                .padding(.horizontal)
            
            ScrollView {
                VStack(spacing: 12) {
                    
                    ForEach(objetos) { objeto in
                        
                        NavigationLink {
                            // PASAMOS EL OBJETO AL ViewModel
                            EquipamientoView(vm: vm)
                                .onAppear {
                                    vm.objetoSeleccionado = objeto
                                    vm.navigateToEquip = true
                                }
                        } label: {
                            HStack {
                                Image(objeto.imagen)
                                    .resizable()
                                    .frame(width: 60, height: 60)
                                    .scaledToFit()
                                    .cornerRadius(8)
                                
                                //Spacer()
                                
                                Text(objeto.nombre)
                                    .foregroundColor(.white)
                                    .font(.title2.bold())
                                    .multilineTextAlignment(.center)
                                    .padding(.leading, 8)
                                
                                Spacer()
                            }
                            .padding(.vertical, 8)
                            .background(Color.fondoobjeto.opacity(0.3))
                            .cornerRadius(10)
                        }
                    }
                }
                .padding()
            }.frame(maxHeight: .infinity)
            
        }.background(Color.fondo.ignoresSafeArea())
            .onAppear(){
            vm.playSound("store")
        }.onDisappear(){
            vm.stopSound()
        }
        
    }// termina body
}
