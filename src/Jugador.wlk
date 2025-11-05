import Banco.*
import Casillero.*
import Estrategias.*
import Tirada.*
import excepcion.*
import estadoDeLibertad.*

class Jugador {
    var dinero 
    var propiedades = []
    var casilleroActual = salida //tendria q ser el primero
    const tirada = new Tirada()
    var estadoDeLibertad = new Libre()
    var enPrision = false
    var estrategiaDeCompra = standard

    method tirada()=tirada

    method dinero()=dinero

    method dinero(dineroNuevo) {dinero += dineroNuevo}

    method propiedades() = propiedades

    method casilleroActual() = casilleroActual

    method casilleroActual(casilleroNuevo) { //para tests
      casilleroActual = casilleroNuevo
    }

    method estaEnPrision(){
      return enPrision //para tests
    }

    // === TIRAR DADOS E IR A PRISIÓN ===
    method jugaCon(tablero) {
      const numeroDeMovimientos = self.tirarDados()
      self.actualizarDoblesSeguidos() //si está en prision se fija si puede salir, si esta Libre se fija los dobles para ir preso
      estadoDeLibertad.moverse(tablero.casillerosDesdeHasta(self.casilleroActual(), numeroDeMovimientos), self) //si esta libre se mueve, si esta preso no hace nada
    }

    method tirarDados() = tirada.tirar()
    

    method actualizarDoblesSeguidos() {
      estadoDeLibertad.actualizarDoblesSeguidos(tirada, self)
    }

    method doblesSeguidos() = estadoDeLibertad.doblesSeguidos() //para tests

    method turnosParaSalir() = estadoDeLibertad.turnosParaSalir()

    method irAPrision() {
      estadoDeLibertad = new Prisionero() 
      enPrision = true
      self.caerEn(prision)
    }

    method salirDePrision() {
      enPrision = false
      estadoDeLibertad = new Libre() //se queda en el casillero pero ya no es prisionero
    }

    // === MOVERSE EN TABLERO ===

    method moverse(casilleros) {
      self.pasarPorTodos(casilleros)
      self.caerEn(casilleros.last())
    }

    method pasarPorTodos(casilleros) {
      casilleros.forEach({casillero => casillero.paso(self)})
    }

    method caerEn(casillero){
      casillero.cayo(self)
      self.casilleroActual(casillero)
    }

    // === PAGAR E HIPOTECAR ===

    method pagarA(alguien, monto) {
      if(!self.puedePagar(monto)) {
        if(propiedades.isEmpty()) {
          self.daTodoA(alguien) 
        }
        else{
          self.hipotecar()
          self.pagarA(alguien, monto)
        }
      }
      else {
        dinero -= monto
        alguien.cobrar(monto)
      }
    }

    method daTodoA(alguien){
        self.pagarA(alguien, self.dinero()) //le da todo lo que tiene al acreedor
        throw new NoPuedePagarException() 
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

    method cayo(unJugador, propiedad){
      if (unJugador != self){
        unJugador.pagarA(self, propiedad.rentaPara(unJugador))
      }
    } 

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
