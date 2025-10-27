import Estrategias.*
import Casillero.*

class Jugador{
  var dinero 
  var propiedades = #{}
  var casilleroActual = 0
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
}

class Dado {
  method tirar() = 1.randomUpTo(7)  
}