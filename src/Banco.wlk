object banco{
  var empresas=#{}
  var campos=#{}
  var propiedades=#{}

  method pagarA(alguien, monto){
    alguien.cobrar(monto)
  }

  method cobrar(monto){}

  method venderPropiedad(propiedad){
    propiedades.remove(propiedad)
  }

  method hipotecame(propiedad, jugador){
    self.pagarA(jugador, (propiedad.valorTotalDePropiedad(jugador)/2))

    propiedades.add(propiedad)
    propiedad.cambiarDuenio(self)
    propiedad.fuisteHipotecada()
  }
}


