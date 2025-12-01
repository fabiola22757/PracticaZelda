//
//  Practica3App.swift
//  Practica3
//
//  Created by Fabiola Juárez Flores on 01/12/25.
//

import SwiftUI

@main
struct Practica3App: App {
    
    // Inicializa el Personaje
    let link = Personaje(
        nombre: "Link",
        imagenNormal: "normal_link",
        imagenAzul: "blue_link",
        imagenRoja: "red_link",
        imagenVerde: "green_link"
    )
    
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                InicioView(
                    vm: GameViewModel(personaje: link)
                )
            }
        }
    }
}
