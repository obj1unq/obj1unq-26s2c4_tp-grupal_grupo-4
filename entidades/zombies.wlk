import entidades.entidad.*
import sonidos.*

class Zombie inherits Mob(image = "zombie.png", vida = 10, position = game.at(0, 0)) {
  const ticksPorPaso = 10 
  const daño = 10
  var ticksDesdeElUltimoPaso = 0
  var estaComiendo = false

  method estaComiendo() = estaComiendo

  method pasarTick() {
    estaComiendo = false
    game.colliders(self).forEach({ algo => algo.tocadoPorZombie(self) })
    if (not estaComiendo) {
      self.avanzar()
    }
  }

  method avanzar() {
    ticksDesdeElUltimoPaso += 1
    if (self.leTocaCaminar()) {
      self.caminar()
    }
  }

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

  override method tocadoPorProyectil(proyectil) {
    proyectil.pegarle(self)
  }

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

  method llegoALaCasa() = position.x() < 0
}

class ZombieCono inherits Zombie(image = "zombie_cono.png", vida = 20) {}

class ZombieCubo inherits Zombie(image = "zombie_cubo.png", vida = 30) {}
