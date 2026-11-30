import managers.manager.Manager

class ManagerProyectiles inherits Manager {

    override method agregarEntidad(proyectil) {
        super(proyectil)
        game.addVisual(proyectil)
    }

    override method hacerPorCadaEntidad(proyectil) {
        proyectil.chocarConLoQueHayEnSuCelda()
        if (proyectil.yaPego()) {
            self.sacarDelManager(proyectil)
        } else if (proyectil.puedeMover()) {
            self.avanzar(proyectil)
        } else {
            self.sacarDelManager(proyectil)
        }
    }

    method avanzar(proyectil) {
        proyectil.mover()
        proyectil.chocarConLoQueHayEnSuCelda()
        if (proyectil.yaPego()) {
            self.sacarDelManager(proyectil)
        }
    }
}
