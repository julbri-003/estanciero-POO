object banco {
    var propiedades=[]

    method propiedades()=propiedades

    method cantidadDeEmpresas()= 1 //sería el default para cuando empieza el juego

    method cayo(unJugador, propiedad){
      unJugador.comprarPropiedadSegunEstrategia(propiedad, propiedad.rentaPara(unJugador)) 
    }

    method pagarA(alguien, monto) {
      alguien.cobrar(monto)
    }

    method cobrar(monto) {
      //No hace nada
    }

    method venderPropiedad(propiedad) {
      propiedades.remove(propiedad)
      propiedad.fuisteComprada()
    }

    method adquirirPropiedad(propiedad) {
      propiedades.add(propiedad)
      propiedad.cambiarDuenio(self)
    }

    method hipotecame(propiedad, jugador) {
      self.pagarA(jugador, (propiedad.valorTotalDePropiedadHipotecada(jugador)))
      self.adquirirPropiedad(propiedad)
      propiedad.fuisteHipotecada()
    }
}


