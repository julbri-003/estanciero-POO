import Propiedades.*
import Banco.*

class AgrupamientoDePropiedades {
    var propiedades = #{}

    method sumaPropiedades(propiedadesNuevas) {
        propiedades = propiedades + propiedadesNuevas}

    method dueniosDePropiedades() {
        return propiedades.map{propiedad => propiedad.duenio()}
    }

    method esDuenioDeAlgunaPropiedad(jugador) {
        return self.dueniosDePropiedades().contains(jugador)
    }

    method existeOtroDuenioAparteDe(jugador) {
        return self.dueniosDePropiedades().any{duenio => duenio != banco and duenio != jugador}
    }

    method propiedadesSinDuenio() {
        return self.dueniosDePropiedades().all{duenio => duenio == banco}
    }


}


class Provincia inherits AgrupamientoDePropiedades {

    method campos() = propiedades

    method validarConstruccionEn(duenio, campo) =
    self.monopolioDe(duenio) && self.construccionPareja(campo)
    
    
    method monopolioDe(duenio) {
        return
        self.dueniosDePropiedades()
        .all{duenioDeCampo => duenioDeCampo==duenio}
    }

    method construccionPareja(campo) {
        return
        self.campos().all{campoDeProvincia =>
        campo.cantidadDeEstancias() <= campoDeProvincia.cantidadDeEstancias()}
    }

}

const gobierno = new GrupoEmpresarial()
class GrupoEmpresarial inherits AgrupamientoDePropiedades {

    method empresasEnJuego()= propiedades

}