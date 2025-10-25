class Casillero{
    var tipo
    method paso(unJugador){
       tipo.paso(unJugador)
    }

    //unJugador.cobrar(tipo.cantidadAlPasar())

    method cayo(unJugador){
        tipo.cayo(unJugador)
    }
}

object salida{
    method paso(unJugador){
        unJugador.cobrar(5000)
    }

    method cayo(unJugador){}
}

class Premio{
    method cayo(unJugador){
        unJugador.cobrar(2500)
    }
}