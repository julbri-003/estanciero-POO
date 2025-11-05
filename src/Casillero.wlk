class Casillero {
    method paso(unJugador) {
        //No hace nada
    } 

    method cayo(unJugador) {
        //No hace nada
    }
}
    
object salida inherits Casillero {
    const montoACobrar=5000

    override method paso(unJugador) {
        unJugador.cobrar(montoACobrar)
    }
}

class Premio inherits Casillero {
    const montoDePremio 

    override method cayo(unJugador) {
        unJugador.cobrar(montoDePremio)
    }
}

const premioGanadero = new Premio(montoDePremio=2500)

object prision inherits Casillero {}

