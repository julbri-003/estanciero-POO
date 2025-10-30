import Banco.*

class Standard{
    method comprarPropiedad(propiedad, precio, jugador){
        jugador.comprarPropiedad(propiedad, precio)
    }
}

class Garca2{
    method comprarPropiedad(propiedad, precio, jugador){
        if(propiedad.sosEmpresa()) {
            if(propiedad.grupoEmpresarial().existeOtroDuenioAparteDe(jugador)){
                jugador.comprarPropiedad(propiedad, precio)
            }else{}
        }
        else{
            if(!propiedad.sosEmpresa()){
                if(propiedad.provincia().hayOtroDuenio()){
                jugador.comprarPropiedad(propiedad, precio)
            }
        }
        }
    }
}

class Garca{
    method comprarPropiedad(propiedad, precio, jugador){
        if(propiedad.validarRequerimientosDeGarca(jugador)) {
            jugador.comprarPropiedad(propiedad, precio)
        }else{}
    }
}

class Imperialista2{
    method comprarPropiedad(propiedad, precio, jugador){
        if(propiedad.sosEmpresa() && propiedad.grupoEmpresarial().empresasSinDuenio()){
            jugador.comprarPropiedad(propiedad, precio)
        }
        else{
            if((jugador.tieneCampoEn(propiedad.provincia())) or (propiedad.provincia().camposLibres()) ){
                jugador.comprarPropiedad(propiedad, precio)
            }
        }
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