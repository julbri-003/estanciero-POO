import Banco.*
import Casillero.*
import Estrategias.*

class Jugador{
  var dinero 
  var propiedades = #{}
  var casilleroActual
  var dobles = 0
  var enPrision = false
  var turnosParaSalir = 0
  var estrategiaDeCompra 

// === TIRAR DADOS E IR A PRISIÓN ===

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
    const dado1= 1.randomUpTo(7) 
    const dado2=1.randomUpTo(7)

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

// === MOVERSE EN TABLERO ===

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


// === PAGAR E HIPOTECAR ===
  
  method pagarA(alguien, monto){
    if(!self.puedePagar(monto)){
      if(propiedades.isEmpty()){
        throw new Exception (message="No lo puede pagar")
      }
      else{
        self.hipotecar()
        self.pagarA(alguien, monto)
      }
    }
    if(self.puedePagar(monto)){
      dinero -= monto
      alguien.cobrar(monto)
    }
  }

  method hipotecar(){
    const propiedad = propiedades.first()
    propiedades.remove(propiedad)
    banco.hipotecame(propiedad, self)
  }

  method cobrar(monto){
    dinero += monto
  }

  method puedePagar(monto){
    return monto <= dinero
  }
// ===== COMPRAR PROPIEDAD ======

  method comprarPropiedadSegúnEstrategia(propiedad, precio, banco){
    estrategiaDeCompra.comprarPropiedad(propiedad, precio, banco, self)
  }

  method comprarPropiedad(propiedad, precio, banco){
    banco.venderPropiedad(propiedad)
    self.adquirirPropiedad(propiedad, precio, banco)
  }

  method adquirirPropiedad(propiedad, precio, banco){
    self.pagarA(banco, precio)
    propiedades.add(propiedad)
    propiedad.cambiarDuenio(self)
  }

  method garcarizate(){
    estrategiaDeCompra = new Garca()
  }

  method imperializate(){
    estrategiaDeCompra = new Imperialista()
  }

  method standarizate(){
    estrategiaDeCompra = new Standard()
  }
////////////////////////////////

  method pagarCostoDeEstancia(costoEstancia){
    self.pagarA(banco, costoEstancia)
  }

  method cantidadDeEmpresas(){
    propiedades.count{propiedad => propiedad.sosEmpresa()}
  }

   
}