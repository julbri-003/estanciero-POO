import Casillero.*
import Banco.*

class Propiedad inherits Casillero{
    var duenio = banco
    var hipotecada = false

    override method cayo(unJugador){
        if (duenio == banco){
            unJugador.comprarPropiedadSegunEstrategia(self, self.rentaPara(unJugador)) 
            if(hipotecada){
                hipotecada=false
            }
         }
        else if (duenio != unJugador){
            unJugador.pagarA(duenio, self.rentaPara(unJugador))
        }
    }

    method rentaPara(unJugador)

    method cambiarDuenio(jugador) {
      duenio = jugador
    }

    method fuisteHipotecada(){
        hipotecada = true
    }

    method rentaSegunHipoteca(){
       if(hipotecada){
        return 1.5
       }
       else{
        return 1
       }
    }
}

class Campo inherits Propiedad{
    const rentaFija 
    var costoEstancia 
    var cantidadDeEstancias = 0
    const provincia

    method sosEmpresa() = false

    method duenio()=duenio

    method cantidadDeEstancias()=cantidadDeEstancias

    method costoDeEstancia()= costoEstancia

    method costoPorEstancias()= costoEstancia * cantidadDeEstancias

    method valorTotalDePropiedad()= rentaFija + self.costoPorEstancias()

    method provincia()= provincia 

    method construirEstancia(duenioDeEstancia){
        if(provincia.validarConstruccionEn(duenioDeEstancia, self)){
            cantidadDeEstancias += 1
            duenioDeEstancia.pagarCostoDeEstancia(costoEstancia)
        }
    }

    override method rentaPara(jugadorQueCayo){
        if(cantidadDeEstancias > 0){
            return (2**cantidadDeEstancias) * rentaFija
        }else{
            return rentaFija * (self.rentaSegunHipoteca())
        }
    }

    method validarRequerimientosDeImperialista(jugador){
        return (provincia.esDuenio(jugador) or provincia.camposSinDuenio())
    }

    method validarRequerimientosDeGarca(jugador){
        return provincia.existeOtroDuenioAparteDe(jugador)
    }
    
}

class Provincia{
    var campos = #{}

    method sumaCampos(camposNuevos){
        campos = campos + camposNuevos
    }

    method validarConstruccionEn(duenio, campo) =
    self.monopolioDe(duenio) && self.construccionPareja(campo)
    
    
    method monopolioDe(duenio){
        return
        self.dueniosDeCampos()
        .all{duenioDeCampo => duenioDeCampo==duenio}
    }

    method construccionPareja(campo){
        return
        campos.all{campoDeProvincia =>
        campo.cantidadDeEstancias() <= campoDeProvincia.cantidadDeEstancias()}
    }

    method dueniosDeCampos(){
        return campos.map{campo => campo.duenio()}
    }

    method esDuenio(jugador){
        return self.dueniosDeCampos().contains(jugador)
    }

    method existeOtroDuenioAparteDe(jugador){
        return self.dueniosDeCampos().any{duenio => duenio != banco and duenio != jugador}
    }

    method camposSinDuenio(){
        return self.dueniosDeCampos().all{duenio => duenio == banco}
    }

}

const gobierno = new GrupoEmpresarial()

class Empresa inherits Propiedad{
    var grupoEmpresarial = gobierno

    method sosEmpresa() = true

    override method rentaPara(jugadorQueCayo){
        return jugadorQueCayo.tirarDados() * 30000 * duenio.cantidadDeEmpresas() * self.rentaSegunHipoteca()
    }

    method valorTotalDePropiedad(jugador){
        self.rentaPara(jugador)
    }

    method grupoEmpresarial()= grupoEmpresarial
    
    method duenio() =  duenio

    method sinDuenio(){
        return self.duenio() == banco
    }
    
    method otroDuenioAparteDe(jugador){
        return self.noEsDuenio(jugador) and !self.sinDuenio()
    }

    method noEsDuenio(jugador){
        return self.duenio() != jugador
    }

    method validarRequerimientosDeImperialista(jugador){
        return grupoEmpresarial.empresasSinDuenio()
    }

    method validarRequerimientosDeGarca(jugador){
        return grupoEmpresarial.existeOtroDuenioAparteDe(jugador)
    }
}

class GrupoEmpresarial{
    var empresasEnJuego=[]

    method empresasSinDuenio(){
        return empresasEnJuego.all{empresa => empresa.sinDuenio()}
    }

    method empresasEnJuego()= empresasEnJuego

    method existeOtroDuenioAparteDe(jugador) {
      return empresasEnJuego.any{empresa => empresa.otroDuenioAparteDe(jugador)}
    }

    method sumaEmpresas(empresas){
        empresasEnJuego = (empresas) 
    }
}