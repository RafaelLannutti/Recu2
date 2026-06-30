import centros.*
import ciudadanos.*
object federacion{
    var potenciaMinima = 20
    const centros =[]
    method agregarCentro(unCentro){
        centros.add(unCentro)
    }
    method ultimoCentro(){
        return centros.last()
    }

    method potenciaMinima() = potenciaMinima
    method potenciaMinima(nuevoValor) {
        potenciaMinima = nuevoValor
    }

    method crearCentro() {
      const nuevoCentro = new Centro(innovacion = 5,capacidadMaxima =centros.size().max(3) )
      self.poblarNuevoCentro(nuevoCentro)
      centros.add(nuevoCentro)
    }

    method poblarNuevoCentro(unCentro) {
      if (centros.isEmpty()){ unCentro.agregarCiudadano(new Ingeniero(edad=25))}
      else{
        centros.forEach({ centro => 
                                    const masJoven = centro.ciudadanoMasJoven()
                                    centro.quitarCiudano(masJoven)
                                    unCentro.agregarCiudadano(masJoven)
                                    })

      }
    }
}