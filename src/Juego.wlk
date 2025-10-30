import Tablero.*
import Jugadores.*

class Juego {
  const property jugadores = []
  var property estaTerminado = false
  const tablero

  method empezar() {
    if (!self.estaTerminado()) {
      jugadores.forEach { jugador => self.queJuegue(jugador) }
    }
  }
  
  method terminar(){
    estaTerminado = true
  }

  method estaTerminado(){
    return estaTerminado
  }

  method queJuegue(unJugador) {
    if(!unJugador.enPrision()){
      unJugador.moverse(tablero.casillerosDesdeHasta(unJugador.casilleroActual(), unJugador.tirarDados()))
    }
    else{
      unJugador.tirarDadosEnPrision()
    }
  }

  method queJuegue2(unJugador) {
    if(!unJugador.enPrision()){
      const nuevoCasillero = unJugador.tirarDados()
      unJugador.actualizarDoblesSeguidos()
      if(!unJugador.enPrision()){
        unJugador.moverse(tablero.casillerosDesdeHasta(unJugador.casilleroActual(), nuevoCasillero))
      }
    }
    else{
      unJugador.tirarDadosEnPrision()
    }
  }
}
