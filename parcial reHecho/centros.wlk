import federacion.*
import ciudadanos.*
class Centro {
    var capacidadMaxima
    var innovacion
    const ciudadanos = []
    method innovacion() = innovacion
    method ciudadanos() = ciudadanos
    method capacidadMaxima() = capacidadMaxima


    method agregarCiudadano(unCiudadano) {
       if(ciudadanos.size() == capacidadMaxima) 
            self.error("Supera la cantidad maxima permitida")
        ciudadanos.add(unCiudadano)
    }
    method quitarCiudano(unCiudadano){
        ciudadanos.remove(unCiudadano)
    }

    method comunidadDestacada() {
      return ciudadanos.filter({c => c.esNotable()})
    }
    method nivelInicialProteccion(){
       return ciudadanos.count({c => c.potencia() >= federacion.potenciaMinima()}) 
    }
    method esElite(){
        return innovacion > 5 &&  ciudadanos.all({c=> c.habilidad() >= 12})
    }
    method capacidadEfectivaProteccion() {
      return self.comunidadDestacada().sum({c => c.potencia()})
    }

    method solicitarContribuciones(){
        if (!ciudadanos.isEmpty()){
            capacidadMaxima += 1
            ciudadanos.forEach({c=>c.realizarContribuciones(self)})
            self.removerMayores65()
        }
    }
    method aumentarInnovacionPorContribucion(unValor){
        innovacion += unValor
    }

    method removerMayores65() {
      ciudadanos.removeall(ciudadanos.filter({c => c.edad() > 65}))
    }

    method ciudadanoMasJoven(){
        return ciudadanos.min({c => c.edad()})
    }
}