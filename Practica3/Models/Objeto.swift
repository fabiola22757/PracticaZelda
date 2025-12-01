//
//  Objetos.swift
//  Practica3
//
//  Created by Fabiola Juárez Flores on 01/12/25.
//

import Foundation

struct Objeto: Identifiable, Hashable {
    let id = UUID()
    let nombre: String
    let imagen: String
}
