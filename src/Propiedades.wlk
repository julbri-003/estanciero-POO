import Casillero.*
import Banco.*

class Propiedad inherits Casillero{
    var duenio = banco

    override method cayo(unJugador){
        if (duenio == banco){
            unJugador.comprarPropiedad(self, self.rentaPara(unJugador)) 
         }
        else if (duenio != unJugador){
            unJugador.pagarRenta(duenio, self.rentaPara(unJugador))
        }
    }

    method rentaPara(h){}

}

class Campo inherits Propiedad{
    const rentaFija 
    var costoEstancia 
    var cantidadDeEstancias 
    const provincia 

    method sosEmpresa() = false

    method valorDeRenta(){
        if(cantidadDeEstancias > 0){
            return 2**(cantidadDeEstancias) * rentaFija
        }else{
            return rentaFija
        }
    }

    method construirEstancia(duenioDeEstancia){
        if(provincia.validarConstruccionEn(duenioDeEstancia, self)){
            cantidadDeEstancias += 1
            duenioDeEstancia.pagarCostoDeEstancia(costoEstancia)
        }
        
    }

    method rentaPara(jugadorQueCayo){
        return self.valorDeRenta()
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

    method sosEmpresa() {true}

    method rentaPara(jugadorQueCayo){
        return 
        jugadorQueCayo.tirarDados() * 30.000 * duenio.cantidadDeEmpresas()
    }
    
}