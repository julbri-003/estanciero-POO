object banco{
    var propiedades=[]

    method propiedades()=propiedades

    method cantidadDeEmpresas()= 1 //sería el default para cuando empiezan las empresas?

    method pagarA(alguien, monto){
      alguien.cobrar(monto)
    }

    method cobrar(monto){
      //No hace nada
    }

    method venderPropiedad(propiedad){
      propiedades.remove(propiedad)
    }

    method adquirirPropiedad(propiedad){
      propiedades.add(propiedad)
      propiedad.cambiarDuenio(self)
    }

    method hipotecame(propiedad, jugador){
      self.pagarA(jugador, (propiedad.valorTotalDePropiedad(jugador)/2))
      self.adquirirPropiedad(propiedad)
      propiedad.fuisteHipotecada()
    }
}


