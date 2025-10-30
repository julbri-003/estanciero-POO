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
    var estadoDeJugador = new Libre()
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
    /*
    method jugaCon2(tablero){
       if(!estaEnPrision){
        const nuevoCasillero = self.tirarDados()
        self.actualizarDoblesSeguidos()
        if(!estaEnPrision){
          self.moverse(tablero.casillerosDesdeHasta(self.casilleroActual(), nuevoCasillero))
        }
      }
      else{
        self.tirarDadosEnPrision()
      }
    }
    */

    method jugaCon(tablero){
      const nuevoCasillero = self.tirarDados() //devuelve numero
      estadoDeJugador.actualizarDoblesSeguidos(tirada, self) //si está en prision se fija si puede salir, si esta Libre se fija los dobles para ir preso
      estadoDeJugador.moverse(tablero.casillerosDesdeHasta(self.casilleroActual(), nuevoCasillero)) //si esta libre se mueve, si esta preso no hace nada
    }

    method tirarDados() {
      return tirada.tirar()
    }
/*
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
*/
    method irAPrision(){
      estaEnPrision = true //estadoDeJugador = prisionero
      self.casilleroActual(prision)
      turnosParaSalir = 3 //estadoDeJugador.turnosParaSalir(3)
    }

    method salirDePrision(){
      estaEnPrision = false //estadoDeJugador = libre
      turnosParaSalir = 0 //se puede borrar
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

class Libre{

    method actualizarDoblesSeguidos(tirada, jugador){
      tirada.actualizarDoblesSeguidos(jugador)
    }

    method moverse(casilleros, jugador) {
      return jugador.moverse(casilleros)
    }
}

class Prisionero{
    var turnosParaSalir

    method turnosParaSalir(numero){
      turnosParaSalir = numero
    }

    method actualizarDoblesSeguidos(tirada, jugador){

      if(tirada.sonDobles()){
        jugador.salirDePrision()
        turnosParaSalir = 0
      }else{
        turnosParaSalir -= 1
        if(turnosParaSalir == 0){
            jugador.salirDePrision()
        }
      }
    }

    method moverse(casilleros, jugador){}
}