class Manager {
  const entidades = []

  method agregarEntidad(entidad) {
    entidades.add(entidad)
  }

  method hayEntidades() = not entidades.isEmpty()

  method sacarEntidad(entidad) {
    entidades.remove(entidad)
  }

  method sacarDelManager(entidad) {
    game.removeVisual(entidad)
    self.sacarEntidad(entidad)
  }

  method tick() {
    self.hacerPorTick()
    entidades.copy().forEach({ entidad => self.hacerPorCadaEntidad(entidad) })
  }

  method hacerPorTick() {}
  method hacerPorCadaEntidad(entidad) {}
}
