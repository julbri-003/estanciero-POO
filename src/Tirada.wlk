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

    method actualizarDoblesSeguidos(unJugador){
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
   method tirar() = 0.randomUpTo(7)  
}