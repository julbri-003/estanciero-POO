import Casillero.*
import Banco.*
import Agrupamientos.*

class Propiedad inherits Casillero {
    var duenio = banco
    var hipotecada = false

    method hipotecada()= hipotecada

    override method cayo(unJugador) {
        duenio.cayo(unJugador, self)
    }

    method rentaPara(unJugador) //abstracto

    method cambiarDuenio(jugador) {
      duenio = jugador
    }

    method fuisteHipotecada() {
        hipotecada = true
    }

    method fuisteComprada(){
        if(hipotecada){
           hipotecada = false
        }
    }

    method rentaSegunHipoteca() {
       if(hipotecada) {
        return 1.5
       }
       else{
        return 1
       }
    }
}

class Campo inherits Propiedad {
    const rentaFija 
    var costoEstancia 
    var cantidadDeEstancias = 0
    const provincia

    method sosEmpresa() = false

    method duenio()=duenio

    method provincia()= provincia 

    method cantidadDeEstancias()=cantidadDeEstancias

    method costoDeEstancia()= costoEstancia

    method costoPorEstancias()= costoEstancia * cantidadDeEstancias

    method valorTotalDePropiedadHipotecada(jugador)= (rentaFija + self.costoPorEstancias()) / 2

    method construirEstancia(duenioDeEstancia) {
        if(provincia.cumpleConstruccionEn(duenioDeEstancia, self)) {
            cantidadDeEstancias += 1
            duenioDeEstancia.pagarCostoDeEstancia(costoEstancia)
        }
    }

    override method rentaPara(jugadorQueCayo) {
        return rentaFija * (2**cantidadDeEstancias) * (self.rentaSegunHipoteca()) 
    }

    method cumpleRequerimientosDeImperialista(jugador) {
        return (provincia.esDuenioDeAlgunaPropiedad(jugador) or provincia.propiedadesSinDuenio())
    }

    method cumpleRequerimientosDeGarca(jugador) { //se puede abstraer a Propiedad si tmb abstraemos la agrupacion
        return provincia.existeOtroDuenioAparteDe(jugador)
    }
    
}

class Empresa inherits Propiedad {
    var grupoEmpresarial = gobierno

    method sosEmpresa() = true

    method grupoEmpresarial()= grupoEmpresarial
    
    method duenio() =  duenio

    override method rentaPara(jugadorQueCayo) {
        return jugadorQueCayo.tirarDados() * 30000 * duenio.cantidadDeEmpresas() * self.rentaSegunHipoteca()
    }

    method valorTotalDePropiedadHipotecada(jugador) {
        return self.rentaPara(jugador) / 2
    }
    
    method otroDuenioAparteDe(jugador) {
        return !self.esDuenio(jugador) and !self.esDuenio(banco)
    }

    method esDuenio(jugador) {
        return self.duenio() == jugador
    }

    method cumpleRequerimientosDeImperialista(jugador) { 
        return grupoEmpresarial.propiedadesSinDuenio()
    }

    method cumpleRequerimientosDeGarca(jugador) {
        return grupoEmpresarial.existeOtroDuenioAparteDe(jugador)
    }
}
