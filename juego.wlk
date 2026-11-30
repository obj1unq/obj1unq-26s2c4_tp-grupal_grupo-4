import wollok.game.*
import tablero.*
import jugador.*
import cabezal.*
import menuPrincipal.*
import sonidos.*
import historial.*

import managers.managerZombies.ManagerZombies
import managers.managerOleadas.Oleadas
import managers.managerProyectiles.ManagerProyectiles
import managers.managerPlantas.ManagerPlantas
import managers.managerDeSoles.ManagerDeSoles

object juego {

    method configurar() {
        game.title("Plantas vs Zombies")
        game.height(6) 
        game.width(10) 
        game.cellSize(100)
        game.schedule(1, { self.cambiar(menuPrincipal) })
    }

    method cambiar(pantalla) {
        game.clear()
        pantalla.mostrar()
        pantalla.sonar()
    }

    method terminar(pantallaFinal) {
        game.schedule(1, { self.cambiar(pantallaFinal) })
    }
}

object partida {
    var managerProyectiles = null
    var managerZombies = null
    var managerPlantas = null
    var oleada = null
    var managerDeSoles = null

    method managerZombies() = managerZombies
    method managerPlantas() = managerPlantas
    method managerProyectiles() = managerProyectiles
    method oleada() = oleada

    method tick() {
        oleada.tick()             
        managerPlantas.tick()     
        managerProyectiles.tick() 
        managerZombies.tick()     
        managerDeSoles.tick()     
        self.chequearFinDelJuego() 
    }

    method mostrar() {
        jugador.reiniciarSoles()
        tablero.dibujarTablero()
        self.crearManagers()
        cabezal.configurar()
        self.programarTicks()
    }

    method sonar() {
        musica.poner("musicaPartida.mp3")
    }
    method zombiesMatados() = managerZombies.zombiesMatados()

    method crearManagers() {
        managerZombies = new ManagerZombies()
        managerProyectiles = new ManagerProyectiles()
        managerPlantas = new ManagerPlantas(managerDeProyectiles = managerProyectiles, managerDeZombies = managerZombies)
        oleada = new Oleadas(managerZombies = managerZombies)
        managerDeSoles = new ManagerDeSoles()
    }

    method programarTicks() {
        game.onTick(250, "mastertick", { self.tick() })
    }

    method perdioElJugador() = managerZombies.algunZombieLlegoALaCasa()

    method chequearFinDelJuego() {
        if (self.perdioElJugador()) {
            self.finalizar()
        }
    }

    method finalizar() {
        historial.registrar(self.resultado())
        juego.terminar(finDePartida)
    }

    method resultado() = new Resultado(nombre = jugador.nombre(),
                                       zombiesMatados = self.zombiesMatados(),
                                       oleada = self.oleadaAlcanzada())

    method oleadaAlcanzada() = oleada.numeroDeOleada()
}
