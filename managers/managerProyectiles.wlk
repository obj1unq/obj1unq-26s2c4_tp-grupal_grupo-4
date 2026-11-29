import managers.manager.Manager

class ManagerProyectiles inherits Manager {

    override method agregarEntidad(proyectil) {
        super(proyectil)
        game.addVisual(proyectil)
    }

    // si choca con un zombie le pega; si no, avanza; y si llegó al borde, desaparece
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

    // después de avanzar se vuelve a chocar: si no, el zombie que estaba en esa celda
    // camina hacia atrás del proyectil en el mismo tick y se cruzan sin tocarse
    method avanzar(proyectil) {
        proyectil.mover()
        proyectil.chocarConLoQueHayEnSuCelda()
        if (proyectil.yaPego()) {
            self.sacarDelManager(proyectil)
        }
    }
}
