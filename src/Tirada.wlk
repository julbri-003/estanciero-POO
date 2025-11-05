class Tirada {
    const dado1 = new Dado()
    const dado2 = new Dado()
    var primerValor = 0
    var segundoValor = 0

    method primerValor(numero) { primerValor = numero}

    method segundoValor(numero) { segundoValor = numero}

    method sonDobles() = primerValor == segundoValor
    
    method tirar() {
      primerValor = dado1.tirar()
      segundoValor = dado2.tirar()
      return  primerValor + segundoValor
    }

}

class Dado {
   method tirar() = 1.randomUpTo(7)  
}