class Libre {
    var doblesSeguidos = 0

    method turnosParaSalir() { //para tests
      return 0
    }

    method moverse(casilleros, jugador) {
      return jugador.moverse(casilleros)
    }

    method actualizarDoblesSeguidos(tirada, unJugador) {
      if(tirada.sonDobles()) {
        doblesSeguidos += 1
        if(doblesSeguidos == 2){
          unJugador.irAPrision()
        }
      }else{
        doblesSeguidos = 0
      }
    }

    method doblesSeguidos() = doblesSeguidos
}

class Prisionero {
    var turnosParaSalir = 3

    method turnosParaSalir(numero) {
      turnosParaSalir = numero
    }
    
    method turnosParaSalir() {
      return turnosParaSalir
    }

    method actualizarDoblesSeguidos(tirada, jugador) {
      if(tirada.sonDobles()) {
        jugador.salirDePrision()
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

    method doblesSeguidos() = 0 //para tests
}