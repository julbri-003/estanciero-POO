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
   // unJugador.moverse(tablero.casillerosDesdeHasta(unJugador.casilleroActual(), unJugador.tirarDados()))
   unJugador.moverse(tablero.casillerosDesdeHasta(unJugador.casilleroActual(), unJugador.tirarDados()))

  }
}
