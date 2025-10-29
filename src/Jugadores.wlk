import Banco.*
import Casillero.*
import Estrategias.*

class Jugador{
  var dinero 
  var propiedades = #{}
  var casilleroActual = 0 //tendria q ser el primero
  const property tirada = new Tirada()
  var property enPrision = false
  var turnosParaSalir = 0
  var estrategiaDeCompra = new Standard()

  method tirada()=tirada

  method dinero()=dinero

  method dinero(dineroNuevo){dinero += dineroNuevo}

  method propiedades() = propiedades

  method casilleroActual() = casilleroActual

  method casilleroActual(casilleroNuevo){casilleroActual = casilleroNuevo}

// === TIRAR DADOS E IR A PRISIÓN ===

  method tirarDados() {
    return tirada.tirar()
  }

  method controlarDobles(){
    tirada.controlarDobles()
  }

///////////////////////////
 /* method tirarDados3() {
    valor1 = dado1.tirar()
    valor2  = dado2.tirar()
  
    return valor1 + valor2
  }

  method controlarDobles3(){
    if(valor1 == valor2){
      doblesSeguidos += 1
      if(doblesSeguidos == 2){
        self.irAPrision()
      }
    }else{
      doblesSeguidos = 0
    }
  }
////////////////////////
  method tirarDados2() {
    valor1 = dado1.tirar()
    valor2 = dado2.tirar()

    self.controlarDobles(dado1, dado2)
    return dado1 + dado2
  }

  method controlarDobles(dadoA, dadoB){
    if(dadoA == dadoB){
      doblesSeguidos += 1
      if(doblesSeguidos == 2){
        self.irAPrision()
      }
    }else{
      doblesSeguidos = 0
    }
  }
  //////////////////////////
  method tirarDados() {
    valor1 = dado1.tirar()
    valor2 = dado2.tirar()

    if(valor1 == valor2){
      doblesSeguidos += 1
      if(doblesSeguidos == 2){
        self.irAPrision()
      }else{
        return (valor1 + valor2) 
      }
    }else{
      doblesSeguidos = 0
      return (valor1 + valor2) 
    }
  }*/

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
    enPrision = true
    self.casilleroActual(prision)
    turnosParaSalir = 3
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
    return provincia.soyDuenio(self)
  }
////////////////////////////////

  method pagarCostoDeEstancia(costoEstancia){
    self.pagarA(banco, costoEstancia)
  }

  method cantidadDeEmpresas(){
    return propiedades.count{propiedad => propiedad.sosEmpresa()}
  }
   
}

class Tirada{
  const dado1 = new Dado()
  const dado2 = new Dado()
  var primerValor = 0
  var segundoValor = 0
  var doblesSeguidos = 0

  method primerValor(numero) { primerValor = numero}

  method segundoValor(numero) { segundoValor = numero}
  
  method doblesSeguidos() = doblesSeguidos

  method tirar(){
    primerValor = dado1.tirar()
    segundoValor = dado1.tirar()
    return  primerValor + segundoValor
  }

  method controlarDobles(unJugador){
    if(self.sonDobles()){
      doblesSeguidos += 1
      if(doblesSeguidos == 2){
        unJugador.irAPrision()
      }
    }else{
      doblesSeguidos = 0
    }
  }

  method sonDobles(){
    return primerValor ==  segundoValor
  }
}

class Dado {
  method tirar() = 1.randomUpTo(7)  
}