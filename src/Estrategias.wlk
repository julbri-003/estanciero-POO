class Standard{
    method comprarPropiedad(propiedad, precio, banco, jugador){
        jugador.comprarPropiedad(propiedad, precio, banco)
    }
}

class Garca{
    method comprarPropiedad(propiedad, precio, banco, jugador){
        if(propiedad.sosEmpresa() && propiedad.grupoEmpresarial().existeOtroDuenio(self)){
            jugador.comprarPropiedad(propiedad, precio, banco)
        }
        else{
            if(propiedad.provincia().hayOtroDuenio()){
                jugador.comprarPropiedad(propiedad, precio, banco)
            }
        }
    }
}

class Imperialista{
    method comprarPropiedad(propiedad, precio, banco, jugador){
        if(propiedad.sosEmpresa() && propiedad.grupoEmpresarial().empresasSinDuenio()){
            jugador.comprarPropiedad(propiedad, precio, banco)
        }
        else{
            if(jugador.tieneCampoEn(propiedad.provincia()) || propiedad.provincia().camposLibres() ){
                jugador.comprarPropiedad(propiedad, precio, banco)
            }
        }
    }
}