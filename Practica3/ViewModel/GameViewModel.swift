//
//  GameViewModel.swift
//  Practica3
//
//  Created by Fabiola Juárez Flores on 01/12/25.
//

import Foundation
import AVFoundation
import Combine

final class GameViewModel: ObservableObject {
    // Inputs / selections
    @Published var nombre: String = "Link"
    @Published var objetoSeleccionado: Objeto?
    @Published var tunicaSeleccionada: Tunica?
    @Published var personaje: Personaje
    @Published var imagenActualPersonaje: String
    
    // Alerta helper
    @Published var showAlertTunicaRemovida: Bool = false
    
    // Navigation helper
    @Published var navigateToEquip: Bool = false
    
    // Audio player
    private var audioPlayer: AVAudioPlayer?
    
    init(personaje: Personaje) {
        self.personaje = personaje
        self.imagenActualPersonaje = personaje.imagenNormal
    }
    
    // Play a sound (resource must be in bundle; pass name without .mp3)
    func playSound(_ name: String) {
        stopSound()
        guard let url = Bundle.main.url(forResource: name, withExtension: "mp3") else { return }
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.numberOfLoops = 0
            audioPlayer?.prepareToPlay()
            audioPlayer?.play()
        } catch {
            print("Error playing sound \(name): \(error)")
        }
    }
    
    func stopSound() {
        audioPlayer?.stop()
        audioPlayer = nil
    }
    
    // Select tunic, set personaje image and play its sound
    func seleccionarTunica(_ tunica: Tunica) {
        // if the same tunica was tapped -> deselect
        if tunicaSeleccionada?.id == tunica.id {
            quitarTunica()
            return
        }
        tunicaSeleccionada = tunica
        imagenActualPersonaje = tunica.personajeImg
        playSound(tunica.soundName)
    }
    
    func quitarTunica() {
        // Solo mostrar la alerta si SÍ había una túnica seleccionada antes de quitarla
        if tunicaSeleccionada != nil {
            showAlertTunicaRemovida = true
        }
        tunicaSeleccionada = nil
        imagenActualPersonaje = personaje.imagenNormal
    }
    
    // Message at bottom
    var mensajeEstado: String {
        let nombreTrim = nombre.trimmingCharacters(in: .whitespacesAndNewlines)
        if nombreTrim.isEmpty {
            return "Favor ingresa tu nombre"
        }
        if tunicaSeleccionada == nil {
            return "Favor selecciona una túnica"
        }
        let tunicaName = tunicaSeleccionada?.nombre ?? ""
        let objetoName = objetoSeleccionado?.nombre ?? "objeto"
        return "\(nombreTrim) con su \(objetoName) y \(tunicaName) comienza una nueva aventura"
    }
}
