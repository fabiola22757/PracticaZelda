//
//  EquipamientoView.swift
//  Practica3
//
//  Created by Fabiola Juárez Flores on 01/12/25.
//

import SwiftUI

struct EquipamientoView: View {
    @ObservedObject var vm: GameViewModel
    
    // Lista de túnicas
    let tunicas: [Tunica] = [
        Tunica(nombre: "Verde", borderColor: .green, imagenTunic: "green_tunic", personajeImg: "green_link", soundName: "intro"),
        Tunica(nombre: "Rojo", borderColor: .red, imagenTunic: "red_tunic", personajeImg: "red_link", soundName: "intro"),
        Tunica(nombre: "Azul", borderColor: .blue, imagenTunic: "blue_tunic", personajeImg: "blue_link", soundName: "intro")
    ]
    
    var body: some View {
        
        VStack(spacing: 16){
            
            HStack(spacing: 12){
                Image("navi")
                    .resizable()
                    .frame(width: 48, height: 48)
                    .scaledToFit()
                TextField("Nombre", text: $vm.nombre)
                    .textFieldStyle(.roundedBorder)
                    .autocapitalization(.words)
                    .disableAutocorrection(true)
            }.padding(.horizontal)
                .padding(.top)
            
            HStack(alignment: .top, spacing: 16){
                VStack{
                    Image(vm.imagenActualPersonaje)
                        .resizable()
                        .frame(width: 100, height: 100)
                        .scaledToFit()
                        .onTapGesture {
                            vm.quitarTunica()
                        }
                    
                    Text(vm.personaje.nombre)
                        .font(.headline)
                }.frame(maxWidth: .infinity)
                
                // Tunicas list
                VStack(spacing: 12){
                    ForEach(tunicas){ tunica in
                        HStack(spacing: 12){
                            Image(tunica.imagenTunic)
                                .resizable()
                                .frame(width: 48, height: 48)
                                .scaledToFit()
                            
                            Text(tunica.nombre)
                                .font(.body)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }.padding(8)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color.white.opacity(0.1))
                                    .stroke(vm.tunicaSeleccionada?.id == tunica.id ? tunica.borderColor : Color.gray, lineWidth: 3)
                            ).onTapGesture {
                                vm.seleccionarTunica(tunica)
                            }
                    }
                    
                    Spacer()
                }.frame(maxWidth: .infinity)
            }.padding(.horizontal)
            
            Spacer()
            
            Text(vm.mensajeEstado)
                .foregroundStyle(.white)
                .font(.headline)
                .multilineTextAlignment(.center)
                .padding()
            
        }.background(Color.fondo.ignoresSafeArea())
            .alert("Túnica Removida", isPresented: $vm.showAlertTunicaRemovida) {
                Button("OK", role: .cancel) {
                    // Acción al presionar OK (puede estar vacío)
                }
            } message: {
                Text("La túnica ha sido removida y el personaje ha vuelto a su atuendo normal.")
            }
        
    } // termina body
}
