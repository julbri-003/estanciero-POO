import Banco.*

class Standard{
    method comprarPropiedad(propiedad, precio, jugador){
        jugador.comprarPropiedad(propiedad, precio)
    }
}


class Garca{
    method comprarPropiedad(propiedad, precio, jugador){
        if(propiedad.validarRequerimientosDeGarca(jugador)) {
            jugador.comprarPropiedad(propiedad, precio)
        }else{}
    }
}

class Imperialista{
    method comprarPropiedad(propiedad, precio, jugador){
        if(propiedad.validarRequerimientosDeImperialista(jugador)){
            jugador.comprarPropiedad(propiedad, precio)
        }
        else{} 
    }
}