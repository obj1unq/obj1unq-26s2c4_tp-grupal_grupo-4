// Todo lo que está en el tablero: tiene una posición y una imagen.
// Solo getters: la posición la cambia cada entidad (por ejemplo, el zombie al caminar), no se la cambian desde afuera.
class Entidad {
    var position
    const image

    method position() = position
    method image() = image

    // Colisiones con double dispatch: el que se mueve le avisa a todo lo que hay en su celda (game.colliders)
    // y cada cosa decide qué le pasa. Por defecto no pasa nada (pasto, soles, otros zombies...)
    method tocadoPorCabezal(cabezal) {}
    method tocadoPorZombie(zombie) {}
    method tocadoPorProyectil(proyectil) {}
}

// Lo que tiene vida: plantas y zombies (mob se refiere a un personaje tipo NPC). Cada clase hija le pone su vida inicial.
class Mob inherits Entidad {
    var vida

    method vida() = vida

    method tieneQueMorir() = vida <= 0

    // está en Mob para que las plantas que dañan (carnívora, explosivas) y los proyectiles traten igual a cualquier zombie
    method recibirDaño(cantidad) {
        vida -= cantidad
    }
}
