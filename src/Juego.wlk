import Tablero.*
import Jugadores.*

class Juego {
  const property jugadores = []
  var property estaTerminado = false
  var tablero

  method empezar() {
    if (not self.estaTerminado()) {
      jugadores.forEach { jugador => self.queJuegue(jugador) }
    }
  }

  method queJuegue(unJugador) {
    unJugador.moverse(
      tablero.casillerosDesdeHasta(unJugador.tuCasilleroActual(), unJugador.tirarDados()))

  }
}
