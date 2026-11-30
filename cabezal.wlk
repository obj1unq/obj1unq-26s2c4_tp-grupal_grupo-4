import wollok.game.*
import tablero.*
import jugador.*
import cartas.*
import juego.*
import entidades.entidad.*

object cabezal inherits Entidad(position = game.at(0, 0), image = "cabezal.png") {

    // MOVIMIENTO: solo dentro del pasto, nunca sobre el panel
    method moverA(destino) {
        if (tablero.esCeldaDePasto(destino)) {
            position = destino
        }
    }

    // PLANTAR: el cabezal traduce la tecla en un pedido, las validaciones las hace cada dueño
    method plantar(carta) {
        self.poner(carta.crearPlantaEn(position))
    }

    method poner(planta) {
        self.managerPlantas().validarCeldaLibre(planta.position()) // antes de cobrar
        jugador.gastarSoles(planta.costoEnSoles())
        self.managerPlantas().plantar(planta)
    }

    method sacar(planta) {
        self.managerPlantas().sacarDelManager(planta)
    }

    method sacarPlantaDeAca() {
        self.sacar(self.managerPlantas().plantaEn(position))
    }

    method managerPlantas() = partida.managerPlantas()

    // TECLAS Y COLISIONES
    method configurar() {
        position = game.at(0, 0)
        game.addVisual(self)
        keyboard.up().onPressDo({ self.moverA(position.up(1)) })
        keyboard.down().onPressDo({ self.moverA(position.down(1)) })
        keyboard.left().onPressDo({ self.moverA(position.left(1)) })
        keyboard.right().onPressDo({ self.moverA(position.right(1)) })
        cartas.disponibles().forEach({ carta =>
            keyboard.num(carta.tecla()).onPressDo({ self.plantar(carta) })
        })
        keyboard.x().onPressDo({ self.sacarPlantaDeAca() })
        game.onCollideDo(self, { algo => algo.tocadoPorCabezal(self) })
        game.errorReporter(self)
    }
}
