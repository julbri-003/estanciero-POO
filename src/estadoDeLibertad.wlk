
object libre {

    method turnosParaSalir() {
      return 0
    }

    method actualizarDoblesSeguidos(tirada, jugador) {
      tirada.actualizarDoblesSeguidos(jugador)
    }

    method moverse(casilleros, jugador) {
      return jugador.moverse(casilleros)
    }
}

class Prisionero {
    var turnosParaSalir

    method turnosParaSalir(numero) {
      turnosParaSalir = numero
    }
    
    method turnosParaSalir() {
      return turnosParaSalir
    }

    method actualizarDoblesSeguidos(tirada, jugador) {

      if(tirada.sonDobles()) {
        jugador.salirDePrision()
        turnosParaSalir = 0
      }else{
        turnosParaSalir -= 1
        if(turnosParaSalir == 0){
            jugador.salirDePrision()
        }
      }
    }

    method moverse(casilleros, jugador) {
      //No hace nada
    }
}