class Casillero{
    method paso(unJugador){
        //No hace nada
    } 

    method cayo(unJugador){
        unJugador.tuNuevoCasilleroEs(self)
    }
}
    
object salida inherits Casillero{

    override method paso(unJugador){
        unJugador.cobrar(5000)
    }
}

class Premio inherits Casillero{
    const montoDePremio 

    override method cayo(unJugador){
        super(unJugador) //para cambiar el casillero
        unJugador.cobrar(montoDePremio)
    }
}

const premioGanadero = new Premio(montoDePremio=2500)

object prision inherits Casillero{

}

