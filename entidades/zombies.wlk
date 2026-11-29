import entidades.entidad.*
import sonidos.*

class Zombie inherits Mob(image = "zombie.png", vida = 10, position = game.at(0, 0)) {
  const ticksPorPaso = 10 // cuántos ticks tarda en dar un paso: más alto, más lento
  const daño = 10
  var ticksDesdeElUltimoPaso = 0
  var estaComiendo = false

  method estaComiendo() = estaComiendo

  // orden: le avisa a lo que hay en su celda que lo tocó (si es una planta, la muerde).
  // Si no está comiendo, avanza
  method pasarTick() {
    estaComiendo = false
    game.colliders(self).forEach({ algo => algo.tocadoPorZombie(self) })
    if (not estaComiendo) {
      self.avanzar()
    }
  }

  // pasa un tick de caminata y, si ya le toca, da un paso
  method avanzar() {
    ticksDesdeElUltimoPaso += 1
    if (self.leTocaCaminar()) {
      self.caminar()
    }
  }

  // consulta: solo pregunta, no cambia nada
  method leTocaCaminar() = ticksDesdeElUltimoPaso >= ticksPorPaso

  method caminar() {
    position = position.left(1)
    ticksDesdeElUltimoPaso = 0
  }

  method atacar(planta) {
    estaComiendo = true
    efectos.reproducir("zombiesComiendo.mp3")
    planta.recibirDaño(daño)
  }

  // double dispatch: un proyectil llegó a su celda, le pide que le pegue
  override method tocadoPorProyectil(proyectil) {
    proyectil.pegarle(self)
  }

  // lo toca un proyectil: suena el impacto y el proyectil hace su efecto (daño, frío...)
  method recibirProyectil(proyectil) {
    efectos.reproducir("impacto.mp3")
    proyectil.aplicarEfecto(self)
  }

  method ralentizar() {
    game.say(self, "Hace frío")
    self.retroceder()
  }

  method retroceder() {
    if (position.x() > 0) {
      position = position.right(1)
    }
  }

  // la casa está a la izquierda del tablero
  method llegoALaCasa() = position.x() < 0
}

class ZombieCono inherits Zombie(image = "zombie_cono.png", vida = 20) {}

class ZombieCubo inherits Zombie(image = "zombie_cubo.png", vida = 30) {}
