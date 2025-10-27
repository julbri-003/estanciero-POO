import Banco.*
import Casillero.*
import Estrategias.*

class Jugador{
  var dinero 
  var propiedades = #{}
  var casilleroActual
  var doblesSeguidos = 0
  const dado1
  const dado2
  var enPrision = false
  var turnosParaSalir = 0
  var estrategiaDeCompra 

// === TIRAR DADOS E IR A PRISIÓN ===

  method tirarDados() {
        if(enPrision) {
            self.tirarEnPrision()
        } else {
            return self.tirarLibre()
        }
    }

    method tirarLibre() {
        const valor1 = dado1.tirar()
        const valor2 = dado2.tirar()

        if(valor1 == valor2){
            doblesSeguidos += 1
            if(doblesSeguidos == 2){
                self.irAPrision()
            }else{
                return (valor1 + valor2) //no se mueve apenas tira, creo? 
            }
        }else{
            doblesSeguidos = 0
            return (valor1 + valor2) //creo q no debería hacer return 
        }
    }

    method tirarEnPrision(){
        const valor1 = dado1.tirar()
        const valor2 = dado2.tirar()

        if(valor1 == valor2){
            self.salirDePrision()
        }else{
            turnosParaSalir -= 1
            if(turnosParaSalir == 0){
                self.salirDePrision()
            }
        }
    }

    method irAPrision(){
        enPrision = true
        casilleroActual = prision
        turnosParaSalir = 3
        doblesSeguidos = 0
    }

    method salirDePrision(){
        enPrision = false
        turnosParaSalir = 0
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