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

class Salida{
    method paso(unJugador){
        unJugador.cobrar(5000)
    }

    method cayo(unJugador){}
}

class Premio{

    method paso(unJugador){}
    
    method cayo(unJugador){
        unJugador.cobrar(2500)
    }
}

class Prision{
    method paso(unJugador){}
    
    method cayo(unJugador){}

    
}

