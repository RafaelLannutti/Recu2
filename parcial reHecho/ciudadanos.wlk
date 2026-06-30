class Ciudadano {
    const edad
    method edad() = edad


    method potenciaBase(){
        return 20 
    }
    method habilidad(){
        return if(edad.between(20, 40)) 15 else 10
    }

    method esNotable(){
         return edad.between(25, 35) && self.condicionAdicional()
    }
    method condicionAdicional()
    method potencia()
    
}

class Ingeniero inherits Ciudadano{
    var nivelEspecializacion = 5

    override method habilidad() {
      return super() + nivelEspecializacion * 3
    }
    override method condicionAdicional(){
        return nivelEspecializacion > 8
    }
    method capacitacion(){
        nivelEspecializacion += 2
        if(!self.esNotable()){ self.sufrirFlasheo()}
    }
    method sufrirFlasheo() {
      nivelEspecializacion = (nivelEspecializacion - 1 ).max(0)
    }
    override method potencia(){
        return self.potenciaBase()
    }
    method realizarContribuciones(unCentro) {
      unCentro.aumentarInnovacionPorContribucion(nivelEspecializacion.div(4))
    }

}
class Guardian inherits Ciudadano{
    var reservaOperativa = 100

    override method potencia(){
        return self.potenciaBase() + reservaOperativa * 0.1
    }
    override method condicionAdicional() {
        return self.potencia() > 50 || reservaOperativa > 150
    }
    
    method entrenar() {
      reservaOperativa = (reservaOperativa + 10).min(300)
    }

    method patrullar() {
      reservaOperativa = (reservaOperativa -  if(self.habilidad().even())20 else 18).max(0)
    }

    method realizarContribuciones(){}

}



