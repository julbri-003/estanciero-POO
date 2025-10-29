class Jugador{
  var dinero 
  var propiedades = #{}
  var casilleroActual = 0 //tendria q ser el primero
  const tirada = new Tirada()
  var enPrision = false
  var turnosParaSalir = 0
  

// === TIRAR DADOS E IR A PRISIÓN ===

  method tirarDados4(){
    return tirada.tirar()
  }

  method controlarDobles4(){
    tirada.controlarDobles(self)
  }
}

class Tirada{
  const dado1 = new Dado()
  const dado2 = new Dado()
  var  primerValor = 0
  var  segundoValor = 0
  var  doblesSeguidos = 0

  method primerValor(numero){ primerValor = numero}

  method segundoValor(numero){ segundoValor = numero}
  
  method doblesSeguidos() = doblesSeguidos
  
  method tirar(){
    primerValor = dado1.tirar()
    segundoValor = dado2.tirar()
    return  primerValor + segundoValor
  }

  method controlarDobles(unJugador){
    if(primerValor == segundoValor){
      doblesSeguidos += 1
      if(doblesSeguidos == 2){
        unJugador.irAPrision()
      }
    }else{
      doblesSeguidos = 0
    }
  }
}

class Dado {
  method tirar() = 1.randomUpTo(7)  
}