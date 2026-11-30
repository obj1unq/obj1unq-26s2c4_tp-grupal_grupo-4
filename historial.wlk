
class Resultado {
    const nombre
    const zombiesMatados
    const oleada

    method puntaje() = zombiesMatados.toString() + " zombies, oleada " + oleada

    method texto() = nombre + ": " + self.puntaje()
}

object historial {
    const resultados = []

    method registrar(resultado) {
        resultados.add(resultado)
    }

    method cantidadDePartidas() = resultados.size()

    method ultimoResultado() = resultados.last()

    method ultimasPartidas(cantidad) = resultados.reverse().take(cantidad)
}
