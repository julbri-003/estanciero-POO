import Banco.*
import Casillero.*
class Jugador{
  var dinero 
  var propiedades = #{}
  var casilleroActual
  var dobles = 0
  var enPrision = false
  var turnosParaSalir = 0

  method tirarDados() {
    if(!enPrision){
      const dado1= 0.randomUpTo(7) //puede ser 1 en vez de 0
      const dado2= 0.randomUpTo(7)

      if (dado1 == dado2){
        dobles +=1
        if (dobles== 2){
          self.irAPrision()
        }
        else{self.devolverSuma(dado1 + dado2)
        }        
      }
      else{
        dobles = 0
        self.devolverSuma(dado1 + dado2)
      }
    }
    else{
      self.intentarTirarDobles()
    }
    
  }

  method devolverSuma(sumaDeDados)= sumaDeDados

  method intentarTirarDobles(){
    const dado1= 0.randomUpTo(7) //puede ser 1 en vez de 0
    const dado2=0.randomUpTo(7)

    if(dado1 == dado2){
      enPrision= false
      turnosParaSalir = 0
    }
    else{
      turnosParaSalir -=1
    }
  }

  method irAPrision(){
    casilleroActual = prision 
    enPrision = true
    turnosParaSalir = 3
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

  method pagarCostoDeEstancia(costoEstancia){
    self.pagarA(banco, costoEstancia)
  }

  method cantidadDeEmpresas(){
    propiedades.count{propiedad => propiedad.sosEmpresa()}
  }

   
}