import managers.manager.*

class ManagerZombies inherits Manager {
  var zombiesMatados = 0

  method zombiesMatados() = zombiesMatados

  // primero se fija si está muerto: así un zombie muerto ya no come ni camina.
  // Si está vivo, el zombie solo se encarga de comer o caminar (colisiones con game.colliders)
  override method hacerPorCadaEntidad(zombie) {
    if (zombie.tieneQueMorir()) {
      self.matar(zombie)
    } else {
      zombie.pasarTick()
    }
  }

  // solo cuentan los que mueren: el que llega a la casa termina la partida, no suma puntos
  method matar(zombie) {
    zombiesMatados += 1
    self.sacarDelManager(zombie)
  }

  // consultas sobre la colección: las responde el dueño de la colección
  method algunZombieLlegoALaCasa() = entidades.any({ zombie => zombie.llegoALaCasa() })

  method hayZombiesEnFila(numeroDeFila) = entidades.any({ zombie => zombie.position().y() == numeroDeFila })

  method zombiesEn(celdas) = entidades.filter({ zombie => celdas.contains(zombie.position()) })

  // para la planta carnívora y las explosivas
  method dañarZombiesEn(celdas, daño) {
    self.zombiesEn(celdas).forEach({ zombie => zombie.recibirDaño(daño) })
  }
}
