class Entidad {
    var position
    const image

    method position() = position
    method image() = image

    method tocadoPorCabezal(cabezal) {}
    method tocadoPorZombie(zombie) {}
    method tocadoPorProyectil(proyectil) {}
}

class Mob inherits Entidad {
    var vida

    method vida() = vida

    method tieneQueMorir() = vida <= 0

    method recibirDaño(cantidad) {
        vida -= cantidad
    }
}
