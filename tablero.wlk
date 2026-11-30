import entidades.entidad.*
import wollok.game.*
import jugador.*
import cartas.*
import juego.partida

class CeldaPasto inherits Entidad(image = "pasto.jpg") {}

class CeldaPanel inherits Entidad(image = "panel.png") {}

object contadorSoles {
    method position() = game.at(0, tablero.filaDelPanel())
    method image() = "sol.png"
    method text() = jugador.soles().toString()
    method textColor() = "000000FF"
}

object contadorOleada {
    method position() = game.at(game.width() - 1, tablero.filaDelPanel())
    method text() = "Oleada " + partida.oleadaAlcanzada()
    method textColor() = "FFFFFFFF"
}

object tablero {

    method filaDelPanel() = game.height() - 1

    method esCeldaDePasto(posicion) =
        posicion.x().between(0, game.width() - 1) and posicion.y().between(0, self.filaDelPanel() - 1)

    method dibujarTablero() {
        self.dibujarPasto(self.filaDelPanel())
        self.dibujarPanel()
    }

    method cubrirDePasto() {
        self.dibujarPasto(game.height())
    }

    method dibujarPasto(cantidadDeFilas) {
        (0 .. cantidadDeFilas - 1).forEach({ y =>
            self.crearFilaCompleta(y)
        })
    }

    method crearFilaCompleta(y) {
        (0 .. game.width() - 1).forEach({ x =>
            self.ponerPastoEn(x, y)
        })
    }

    method ponerPastoEn(x, y) {
        const pasto = new CeldaPasto(position = game.at(x, y))
        game.addVisual(pasto)
    }

    method dibujarPanel() {
        (0 .. game.width() - 1).forEach({ x =>
            game.addVisual(new CeldaPanel(position = game.at(x, self.filaDelPanel())))
        })
        game.addVisual(contadorSoles)
        game.addVisual(contadorOleada)
        cartas.disponibles().forEach({ carta => game.addVisual(carta) })
    }
}
