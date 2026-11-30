import managers.manager.*

class ManagerPlantas inherits Manager {
    const managerDeProyectiles
    const managerDeZombies 

    override method hacerPorCadaEntidad(planta) {
        if (planta.tieneQueMorir()) {
            self.sacarDelManager(planta)
        } else {
            planta.pasarTick(self)
        }
    }

    method lanzar(proyectil) {
        managerDeProyectiles.agregarEntidad(proyectil)
    }

    method hayPlantaEn(posicion) = entidades.any({ planta => planta.position() == posicion })

    method plantaEn(posicion) = entidades.findOrElse({ planta => planta.position() == posicion },
                                                     { self.error("No hay ninguna planta acá") })

    method validarCeldaLibre(posicion) {
        if (self.hayPlantaEn(posicion)) {
            self.error("Ya hay una planta acá")
        }
    }

    method plantar(planta) {
        self.validarCeldaLibre(planta.position())
        self.agregarEntidad(planta)
        game.addVisual(planta)
    }

    method hayZombiesEnFila(numeroDeFila) = managerDeZombies.hayZombiesEnFila(numeroDeFila)

    method zombiesEn(celdas) = managerDeZombies.zombiesEn(celdas)

    method dañarZombiesEn(celdas, daño) {
        managerDeZombies.dañarZombiesEn(celdas, daño)
    }
}
