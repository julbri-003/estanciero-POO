import Tablero.*
import Jugadores.*

class Juego {
  const property jugadores = []
  var property estaTerminado = false
  var tablero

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
    unJugador.moverse(
      tablero.casillerosDesdeHasta(unJugador.tuCasilleroActual(), unJugador.tirarDados()))

  }
}
