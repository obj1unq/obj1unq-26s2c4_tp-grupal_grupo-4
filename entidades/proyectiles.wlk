import entidades.entidad.*

class Proyectil inherits Entidad(image = "proyectil.png") {
    const daño = 10
    var yaPego = false 

    method yaPego() = yaPego

    method puedeMover() = position.x() < game.width() - 1

    method chocarConLoQueHayEnSuCelda() {
        game.colliders(self).forEach({ algo => algo.tocadoPorProyectil(self) })
    }

    method pegarle(zombie) {
        if (not yaPego) {
            yaPego = true
            zombie.recibirProyectil(self)
        }
    }

    method mover() {
        position = position.right(1)
    }

    method aplicarEfecto(zombie) {
        zombie.recibirDaño(daño)
    }
}


class ProyectilHelado inherits Proyectil(image = "proyectilhielo.png") { 
    override method aplicarEfecto(zombie) { 
        super(zombie)
        zombie.ralentizar() // Aplica el efecto de hielo 
        } }


class ProyectilRojo inherits Proyectil(image = "proyectilfuego.png", daño = 30) { }
    
