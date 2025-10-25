class Jugador{
  var dinero =
  var propiedades = #{}
  var casilleroActual

  method tirarDados() {
    return 0.randomUpTo(7) + 0.randomUpTo(7) //puede ser 1 en vez de 0
  }

  method moverse(casilleros){
    self.pasarPorTodos(casilleros)
    self.caerEnElUltimo(casilleros)
  }

  method pasarPorTodos(casilleros){
    casilleros.forEach({casillero => casillero.paso(self)})
  }

  method caerEnElUltimo(casilleros) {
    casilleros.last().cayo(self)
    casilleroActual = casilleros.last()
  }
  
  method pagarA(alguien, monto){
    if(!self.puedePagar(monto)){
      throw new Exception (message="No lo puede pagar")
    }
    if(self.puedePagar(monto)){
      dinero -= monto
      alguien.cobrar(monto)
    }
  }

  method cobrar(monto){
    dinero += monto
  }

  method puedePagar(monto){
    return monto <= dinero
  }

  method comprarPropiedad(propiedad, precio){

  }


  method pagarCostoDeEstancia(costoEstancia){}

  method cantidadDeEmpresas(){
    propiedades.count{propiedad => propiedad.sosEmpresa()}
  }

   
}