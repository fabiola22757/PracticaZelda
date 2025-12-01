//
//  Tunica.swift
//  Practica3
//
//  Created by Fabiola Juárez Flores on 01/12/25.
//

import Foundation
import SwiftUI

struct Tunica: Identifiable {
    let id = UUID()
    let nombre: String // "Verde" / "Rojo / "Azul"
    let borderColor: Color
    let imagenTunic: String  // blue_tunic, red_tunic, green_tunic
    let personajeImg: String // blue_link, red_link, green_link
    let soundName: String
}
