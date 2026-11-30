object jugador {
    var nombre = ""
    const solesIniciales = 150
    var soles = solesIniciales
    const largoMaximoNombre = 12

    method nombre() = nombre
    method soles() = soles

    method reiniciarSoles() {
        soles = solesIniciales
    }

    method ganarSoles(cantidad) {
        soles += cantidad
    }

    method puedePagar(costo) = soles >= costo

    method gastarSoles(cantidad) {
        if (not self.puedePagar(cantidad)) {
            self.error("No te alcanzan los soles")
        }
        soles -= cantidad 
    }

    method borrarNombre() {
        nombre = ""
    }

    method escribirLetra(letra) {
        if (nombre.size() < largoMaximoNombre) {
            nombre = nombre + letra 
        }
    }

    method borrarLetra() {
        if (not nombre.isEmpty()) {
            nombre = nombre.substring(0, nombre.size() - 1) 
        }
    }

    method validarNombre() { 
        if (nombre.isEmpty()) {
            self.error("Escribí tu nombre primero")
        }
    }
}
