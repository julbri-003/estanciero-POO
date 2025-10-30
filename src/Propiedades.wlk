import Casillero.*
import Banco.*
import Agrupamientos.*

class Propiedad inherits Casillero{
    var duenio = banco
    var hipotecada = false

    method hipotecada()= hipotecada

    override method cayo(unJugador) {
        super(unJugador)
        if (duenio == banco){
            unJugador.comprarPropiedadSegunEstrategia(self, self.rentaPara(unJugador)) 
            if(hipotecada){
                hipotecada=false
            }
         }
        else if (duenio != unJugador) {
            unJugador.pagarA(duenio, self.rentaPara(unJugador))
        }
    }

    method rentaPara(unJugador)

    method cambiarDuenio(jugador) {
      duenio = jugador
    }

    method fuisteHipotecada() {
        hipotecada = true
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

    method valorTotalDePropiedad(jugador)= rentaFija + self.costoPorEstancias()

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
        return (provincia.esDuenio(jugador) or provincia.propiedadesSinDuenio())
    }

    method validarRequerimientosDeGarca(jugador){ //se puede abstraer a Propiedad si tmb abstraemos la agrupacion
        return provincia.existeOtroDuenioAparteDe(jugador)
    }
    
}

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

    method validarRequerimientosDeImperialista(jugador){ //tmb se puede abstraer quizas con un super?
        return grupoEmpresarial.propiedadesSinDuenio()
    }

    method validarRequerimientosDeGarca(jugador){
        return grupoEmpresarial.existeOtroDuenioAparteDe(jugador)
    }
}
