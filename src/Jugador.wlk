import Banco.*
import Casillero.*
import Estrategias.*
import Tirada.*
import Excepcion.*
import estadoDeLibertad.*

class Jugador {
    var dinero 
    var propiedades = []
    var casilleroActual = 0 //tendria q ser el primero
    const property tirada = new Tirada()
    var estadoDeLibertad = libre
    var estrategiaDeCompra = standard

    method tirada()=tirada

    method dinero()=dinero

    method dinero(dineroNuevo) {dinero += dineroNuevo}

    method propiedades() = propiedades

    method casilleroActual() = casilleroActual

    method casilleroActual(casilleroNuevo) {
      casilleroActual = casilleroNuevo}

    method tuNuevoCasilleroEs(casillero) {
      self.casilleroActual(casillero)
    }

    method estaEnPrision(){
      return not(estadoDeLibertad == libre)
    }

    // === TIRAR DADOS E IR A PRISIÓN ===

    method jugaCon(tablero) {
      const nuevoCasillero = self.tirarDados() //devuelve numero
      self.actualizarDoblesSeguidos() //si está en prision se fija si puede salir, si esta Libre se fija los dobles para ir preso
      estadoDeLibertad.moverse(tablero.casillerosDesdeHasta(self.casilleroActual(), nuevoCasillero), self) //si esta libre se mueve, si esta preso no hace nada
    }

    method tirarDados() = tirada.tirar()
    

    method actualizarDoblesSeguidos() {
      estadoDeLibertad.actualizarDoblesSeguidos(tirada, self)
    }

    method turnosParaSalir() = estadoDeLibertad.turnosParaSalir()

    method irAPrision() {
      estadoDeLibertad = new Prisionero(turnosParaSalir = 3) //estaEnPrision = true
      self.casilleroActual(prision)
    }

    method salirDePrision() {
      estadoDeLibertad = libre //se queda en el casillero pero ya no es prisionero
    }

    // === MOVERSE EN TABLERO ===

    method moverse(casilleros) {
      self.pasarPorTodos(casilleros)
      self.caerEnElUltimo(casilleros)
    }

    method pasarPorTodos(casilleros) {
      casilleros.forEach({casillero => casillero.paso(self)})
    }

    method caerEnElUltimo(casilleros) {
      casilleros.last().cayo(self)
      casilleroActual = casilleros.last()
    }


    // === PAGAR E HIPOTECAR ===

    method pagarA(alguien, monto) {
      if(!self.puedePagar(monto)) {
        if(propiedades.isEmpty()) {
          self.pagarA(alguien, self.dinero()) //le da todo lo que tiene al acreedor
          throw new NoPuedePagarException() //throw new Exception (message="No lo puede pagar") 
        }
        else{
          self.hipotecar()
          self.pagarA(alguien, monto)
        }
      }
      if(self.puedePagar(monto)) {
        dinero -= monto
        alguien.cobrar(monto)
      }
    }

    method hipotecar() {
      const propiedad = propiedades.first()
      propiedades.remove(propiedad)
      banco.hipotecame(propiedad, self)
    }

    method cobrar(monto) {
      dinero += monto
    }

    method puedePagar(monto) = monto <= dinero

    // ===== COMPRAR PROPIEDAD ======
    //saque banco de los métodos pq es WKO
    method comprarPropiedadSegunEstrategia(propiedad, precio) {
      estrategiaDeCompra.comprarPropiedad(propiedad, precio, self)
    }

    method comprarPropiedad(propiedad, precio) {
      banco.venderPropiedad(propiedad)
      self.adquirirPropiedad(propiedad, precio)
    }

    method adquirirPropiedad(propiedad, precio) {
      self.pagarA(banco, precio)
      propiedades.add(propiedad)
      propiedad.cambiarDuenio(self)
    }

    method garcarizate() {
      estrategiaDeCompra = garca
    }

    method imperializate() {
      estrategiaDeCompra = imperialista
    }

    method standarizate() {
      estrategiaDeCompra = standard
    }

    method tieneCampoEn(provincia) {
      return provincia.esDuenioDeAlgunaPropiedad(self)
    }
    ////////////////////////////////

    method pagarCostoDeEstancia(costoEstancia) {
      self.pagarA(banco, costoEstancia)
    }

    method cantidadDeEmpresas() {
      return propiedades.count{propiedad => propiedad.sosEmpresa()}
    }
   
}
