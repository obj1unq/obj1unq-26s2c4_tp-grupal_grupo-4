import managers.manager.*

class ManagerZombies inherits Manager {
  var zombiesMatados = 0

  method zombiesMatados() = zombiesMatados

  override method hacerPorCadaEntidad(zombie) {
    if (zombie.tieneQueMorir()) {
      self.matar(zombie)
    } else {
      zombie.pasarTick()
    }
  }

  method matar(zombie) {
    zombiesMatados += 1
    self.sacarDelManager(zombie)
  }

  method algunZombieLlegoALaCasa() = entidades.any({ zombie => zombie.llegoALaCasa() })

  method hayZombiesEnFila(numeroDeFila) = entidades.any({ zombie => zombie.position().y() == numeroDeFila })

  method zombiesEn(celdas) = entidades.filter({ zombie => celdas.contains(zombie.position()) })

  method dañarZombiesEn(celdas, daño) {
    self.zombiesEn(celdas).forEach({ zombie => zombie.recibirDaño(daño) })
  }
}
