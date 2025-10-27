import Casillero.*
import Banco.*

class Propiedad inherits Casillero{
    var duenio = banco
    var hipotecada = false

    override method cayo(unJugador){
        if (duenio == banco){
            unJugador.comprarPropiedad(self, self.rentaPara(unJugador)) 
         }
        else if (duenio != unJugador){
            unJugador.pagarRenta(duenio, self.rentaPara(unJugador))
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
        hipotecada = false //valor y devuelve 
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
    var cantidadDeEstancias 
    const provincia

    method sosEmpresa() = false

    method duenio(){
        return duenio
    }

    method costoPorEstancias(){
        return costoEstancia * cantidadDeEstancias
    }

    method valorTotalDePropiedad(){
        return rentaFija + self.costoPorEstancias()
    }

    method construirEstancia(duenioDeEstancia){
        if(provincia.validarConstruccionEn(duenioDeEstancia, self)){
            cantidadDeEstancias += 1
            duenioDeEstancia.pagarCostoDeEstancia(costoEstancia)
        }
    }

    override method rentaPara(jugadorQueCayo){
        if(hipotecada){
            return rentaFija*1.5
            hipotecada=false
        }
        else{
            if(cantidadDeEstancias > 0){
            return 2**(cantidadDeEstancias) * rentaFija
        }else{
            return rentaFija
        }
        }
    }

    method rentaPara2(jugadorQueCayo){
        if(cantidadDeEstancias > 0){
            return (2**cantidadDeEstancias) * rentaFija
        }else{
            return rentaFija * (self.rentaSegunHipoteca())
        }
    }
    
}

class Provincia{
    const campos = #{}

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
}

class Empresa inherits Propiedad{
    var grupoEmpresarial

    method sosEmpresa() = true

    override method rentaPara(jugadorQueCayo){
        return jugadorQueCayo.tirarDados() * 30.000 * duenio.cantidadDeEmpresas() * self.rentaSegunHipoteca()
    }

    method valorTotalDePropiedad(jugador){
        self.rentaPara(jugador)
    }

    method grupoEmpresarial(){
        return grupoEmpresarial
    }

    method duenio(){
        return duenio
    }

    method sinDuenio(){
        return self.duenio() == banco
    }
    
    method otroDuenioAparteDe(jugador){
        return self.duenio()!= jugador && !self.sinDuenio()
    }
}

class GrupoEmpresarial{
    var empresasEnJuego=#{}

    method empresasSinDuenio(){
        return empresasEnJuego.all{empresa => empresa.sinDuenio()}
    }

    method existeOtroDuenio() {
      return empresasEnJuego.any{empresa => empresa.otroDuenioAparteDe(self)}
    }
}