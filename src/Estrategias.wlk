import Banco.*

object standard { //pueden ser objetos pq son stateless heredan de la c.a. Estrategia
    method comprarPropiedad(propiedad, precio, jugador) {
        jugador.comprarPropiedad(propiedad, precio)
    }
}


object garca {
    method comprarPropiedad(propiedad, precio, jugador) {
        if(propiedad.validarRequerimientosDeGarca(jugador)) {
            jugador.comprarPropiedad(propiedad, precio)
        }
    }
}

object imperialista {
    method comprarPropiedad(propiedad, precio, jugador) {
        if(propiedad.validarRequerimientosDeImperialista(jugador)) {
            jugador.comprarPropiedad(propiedad, precio)
        }
    }
}