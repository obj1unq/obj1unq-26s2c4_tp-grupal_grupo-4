import wollok.game.*

object musica {
    var sonando = silencio
    var archivoSonando = ""

    method poner(archivo) {
        if (archivo != archivoSonando) {
            self.parar()
            sonando = game.sound(archivo)
            sonando.shouldLoop(true)
            sonando.volume(0.3) 
            sonando.play()
            archivoSonando = archivo
        }
    }

    method parar() {
        sonando.stop()
        sonando = silencio
        archivoSonando = ""
    }
}

object silencio {
    method stop() {}
}

object efectos {
    method reproducir(archivo) {
        game.sound(archivo).play()
    }
}
