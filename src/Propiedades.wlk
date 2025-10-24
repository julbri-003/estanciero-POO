import ./src/Jugadores.wlk

class Propiedad{
    //var duenio= banco

}

class Campo{
    const rentaFija =
    var costoEstancia =
    var cantidadDeEstancias =
    const provincia = 

    method sosEmpresa() = false

    method valorDeRenta(){
        if(cantidadDeEstancias > 0){
            return 2**(cantidadDeEstancias) * rentaFija
        }else{
            return rentaFija
        }
    }

    method construirEstancia(duenio){
        if(provincia.validarConstruccionEn(duenio, self)){
            cantidadDeEstancias += 1
            duenio.pagarCostoDeEstancia(costoEstancia)
        }
        
    }

    method rentaPara(jugadorQueCayo){
        return self.valorDeRenta()
    }
    
}

class Provincia{
    const campos = #{}

    method construiEstanciaEn(duenio, campo) =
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

class Empresa{
    var duenio = ""

    method sosEmpresa() = true

    rentaPara(jugadorQueCayo){
        return 
        jugadorQueCayo.tirarDados() * 30.000 * duenio.cantidadDeEmpresas()
    }


    
}