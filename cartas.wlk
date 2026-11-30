import wollok.game.*
import entidades.plantas.*
import tablero.*
import juego.*

class Carta {
    const property tecla
    const property image

    method position() = game.at(tecla, tablero.filaDelPanel())
    method text() = tecla.toString()
    method textColor() = "FFFFFFFF"

    method crearPlantaEn(posicion)
}

object cartaGirasol inherits Carta(tecla = 1, image = "cartaGirasol.png") {
    override method crearPlantaEn(posicion) = new Girasol(position = posicion)
}

object cartaLanzaguisante inherits Carta(tecla = 2, image = "cartaLanzaguisante.png") {
    override method crearPlantaEn(posicion) = new LanzaGuisante(position = posicion)
}

object cartaNuez inherits Carta(tecla = 3, image = "cartaNuez.png") {
    override method crearPlantaEn(posicion) = new Nuez(position = posicion)
}

object cartaPetaCereza inherits Carta(tecla = 4, image = "cartaPetacereza.png") {
    override method crearPlantaEn(posicion) = new Petacereza(position = posicion)
}

object cartaPatapum inherits Carta(tecla = 5, image = "cartaPatapum.png") {
    override method crearPlantaEn(posicion) = new Patapum(position = posicion)
}

object cartaRepetidora inherits Carta(tecla = 6, image = "cartaRepetidora.png") {
    override method crearPlantaEn(posicion) = new Repetidora(position = posicion)
}


object cartaPlantaCarnivora inherits Carta(tecla = 7, image = "cartaPlantacarnivora.png"){
    override method crearPlantaEn(posicion) = new PlantaCarnivora(position = posicion)
}

object cartaHielaGuisante inherits Carta(tecla = 8, image = "cartaHielaguisante.png"){
    override method crearPlantaEn(posicion) = new HielaGuisante(position = posicion)
}

object cartas {
    // las cartas que aparecen en el panel. Para agregar una planta nueva alcanza con sumar su carta acá
    method disponibles() = [cartaLanzaguisante, cartaGirasol, cartaNuez, cartaPetaCereza, cartaPatapum, cartaRepetidora, cartaPlantaCarnivora, cartaHielaGuisante]
}
