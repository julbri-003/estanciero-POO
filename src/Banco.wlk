object banco{
    var dinero 
    
    method cantidadDeEmpresas(){

    }

    method pagarA(alguien, monto){
      if(!self.puedePagar(monto)){
        throw new Exception (message="No lo puede pagar")
      }
      if(self.puedePagar(monto)){
        dinero -= monto
        alguien.cobrar(monto)
      }
    }

    method cobrar(monto){
      dinero += monto
    }

    method puedePagar(monto){
      return monto <= dinero
    }
    method pagar(monto){

    }

}