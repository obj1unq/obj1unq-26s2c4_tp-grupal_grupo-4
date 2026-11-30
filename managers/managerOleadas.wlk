import manager.*
import random.*
import tablero.*
import entidades.zombies.*

class Oleadas inherits Manager {
  const managerZombies
  const azar = generadorDeNumeros 
  const cadaCuantasOleadasHayHorda = 5
  const ticksMinimosDeDescanso = 50
  const ticksMaximosDeDescanso = 100
  var numeroDeOleada = 0
  var ticksDeDescanso = 0

  method numeroDeOleada() = numeroDeOleada

  override method hacerPorTick() {
    if (self.hayEntidades()) {
      self.desencolarZombie()
    } else {
      self.descansarOEmpezarOleada()
    }
  }

  method descansarOEmpezarOleada() {
    if (ticksDeDescanso == 0) {
      self.generarNuevaOleada()
      ticksDeDescanso = azar.numeroEntre(ticksMinimosDeDescanso, ticksMaximosDeDescanso)
    } else {
      ticksDeDescanso -= 1
    }
  }

  method generarNuevaOleada() {
    numeroDeOleada += 1
    if (self.esHorda()) {
      avisoDeHorda.mostrar()
    }
    self.cantidadDeZombies().times({ i => self.agregarEntidad(self.crearZombieAleatorio()) })
  }

  method esHorda() = numeroDeOleada % cadaCuantasOleadasHayHorda == 0

  method cantidadDeZombies() {
    const cantidad = azar.numeroEntre(numeroDeOleada, numeroDeOleada * 2)
    return if (self.esHorda()) cantidad * 2 else cantidad
  }

  method tiposDisponiblesSegunOleada() {
    if (numeroDeOleada <= 2) return [{ pos => new Zombie(position = pos) }]
    if (numeroDeOleada <= 4) return [{ pos => new Zombie(position = pos) }, { pos => new ZombieCono(position = pos) }]
    return [{ pos => new Zombie(position = pos) }, { pos => new ZombieCono(position = pos) }, { pos => new ZombieCubo(position = pos) }]
  }

  method crearZombieAleatorio() = azar.unoDe(self.tiposDisponiblesSegunOleada()).apply(self.lugarDeEntrada())

  method lugarDeEntrada() = game.at(game.width() - 1, azar.numeroEntre(0, tablero.filaDelPanel() - 1))

  method desencolarZombie() {
    const zombie = entidades.first()
    self.sacarEntidad(zombie)
    managerZombies.agregarEntidad(zombie)
    game.addVisual(zombie)
  }
}

object avisoDeHorda {
  method position() = game.center()
  method text() = "¡SE ACERCA UNA GRAN HORDA!"
  method textColor() = "FF4040FF"

  method mostrar() {
    game.addVisual(self)
    game.schedule(3000, { self.ocultar() })
  }

  method ocultar() {
    if (game.hasVisual(self)) {
      game.removeVisual(self)
    }
  }

  method tocadoPorCabezal(cabezal) {}
  method tocadoPorZombie(zombie) {}
  method tocadoPorProyectil(proyectil) {}
}
