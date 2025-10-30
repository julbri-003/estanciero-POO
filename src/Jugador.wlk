import Banco.*
import Casillero.*
import Estrategias.*
import Tirada.*

class Jugador{
    var dinero 
    var propiedades = []
    var casilleroActual = 0 //tendria q ser el primero
    const property tirada = new Tirada()
    var property estaEnPrision = false
    var property turnosParaSalir = 0
    var estrategiaDeCompra = new Standard()

    method tirada()=tirada

    method dinero()=dinero

    method dinero(dineroNuevo){dinero += dineroNuevo}

    method propiedades() = propiedades

    method casilleroActual() = casilleroActual

    method casilleroActual(casilleroNuevo){casilleroActual = casilleroNuevo}

    method tuNuevoCasilleroEs(casillero){
      self.casilleroActual(casillero)
    }

    // === TIRAR DADOS E IR A PRISIÓN ===

    method tirarDados() {
      return tirada.tirar()
    }

    method actualizarDoblesSeguidos(){
      tirada.actualizarDoblesSeguidos(self)
    }

    method tirarDadosEnPrision(){
      tirada.tirar()

      if(tirada.sonDobles()){
        self.salirDePrision()
      }else{
        turnosParaSalir -= 1
        if(turnosParaSalir == 0){
            self.salirDePrision()
        }
      }
    }

    method irAPrision(){
      estaEnPrision = true
      self.casilleroActual(prision)
      turnosParaSalir = 3
    }

    method salirDePrision(){
      estaEnPrision = false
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
          throw new Exception (message="No lo puede pagar") //throw new NoPuedePagarException() 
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
    //saque banco de las funciones pq es WKO
    method comprarPropiedadSegunEstrategia(propiedad, precio){
      estrategiaDeCompra.comprarPropiedad(propiedad, precio, self)
    }

    method comprarPropiedad(propiedad, precio){
      banco.venderPropiedad(propiedad)
      self.adquirirPropiedad(propiedad, precio)
    }

    method adquirirPropiedad(propiedad, precio){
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

    method tieneCampoEn(provincia){
      return provincia.esDuenio(self)
    }
    ////////////////////////////////

    method pagarCostoDeEstancia(costoEstancia){
      self.pagarA(banco, costoEstancia)
    }

    method cantidadDeEmpresas(){
      return propiedades.count{propiedad => propiedad.sosEmpresa()}
    }
   
}
