import Casillero.*

class Jugador{
    var dinero 
    var propiedades = #{}
    var casilleroActual
    var doblesSeguidos = 0
    const dado1
    const dado2
    var enPrision = false
    var turnosParaSalir = 0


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

    method devolverSuma(sumaDeDados)= sumaDeDados
}


class Dado {
  method tirar() = 1.randomUpTo(7)  
}