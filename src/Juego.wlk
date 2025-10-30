import Tablero.*
import Jugador.*

class Juego {
    const property jugadores = []
    var property estaTerminado = false
    const tablero

    method empezar() {
      if (!self.estaTerminado()) {
        jugadores.forEach { jugador => self.queJuegue(jugador) }
      }
    }

    method terminar() {
      estaTerminado = true
    }

    method estaTerminado() {
      return estaTerminado
    }
    
    method queJuegue(unJugador) {
      unJugador.jugaCon(tablero)
    }
}
