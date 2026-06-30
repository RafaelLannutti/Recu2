
object foz {
  const property roles = [estratega,arquitecto,guia]
}
object estratega {
  method condicionRol(unEntrenador){
    return unEntrenador.nivelPrecision() > 80
  }
}
object arquitecto {
  method condicionRol(unEntrenador){
    return unEntrenador.estaEnSintonia()
  }
}
object guia{
    method condicionRol(unEntrenador){
        return true
    }
}

class Equipo{
    const nombre
    var energia
    const entrenador
    const tecnologias = []
    method entrenador() {
      return entrenador
    }
    method energia(){
        return energia
    }
    method agregarTecnologia(unaTecnologia){
        tecnologias.add(unaTecnologia)
    }

    method energiaTotal() {
      const subtotal = energia + self.tecnologiasActivas() 
      return subtotal + self.valorAdicional(subtotal)
    }
    method tecnologiasActivas(){
        return tecnologias.sum({t => t.valorEnergetico()})
    }
    method todasSusTecnologiasActivas2(){
        return tecnologias.filter({t=>t.activa()})
    }
    method todasSusTecnologiasActivas() {
      return tecnologias.all({t =>t.activa()})
    }
    method valorAdicional(unValor)
    method esPrestigioUniversal() 

}

class Luminico inherits Equipo {
  const radiacion
  const cristales = []

  override method valorAdicional(unValor){
    return if (radiacion < 5000) unValor * 0.1  else 0
  }

  override method esPrestigioUniversal(){
    return cristales.size() >= 3 && entrenador.esEliteGalactica() && self.todasSusTecnologiasActivas2().size() >0
  }
}
class Sintetico inherits Equipo {
  const nivelProcesamiento
  const modulosActivos
  var certificado = false
  method certificado() {
    return certificado
  }

  method certificar(){
    certificado = true
  }

  override method valorAdicional(unValor){
    return if (modulosActivos > 5) unValor * 0.2 * (-1) else 0
  }

  override method esPrestigioUniversal(){
    return self.certificado() && modulosActivos > 3 && self.todasSusTecnologiasActivas()
  }
}
class Eterico inherits Equipo {
    const fluctuacionDimensional
    const cantidadPortales = []

    override method esPrestigioUniversal(){
        return fluctuacionDimensional > 75 && cantidadPortales.size() > 1 && self.todasSusTecnologiasActivas() > 1 
    }
    override method valorAdicional(unValor) {
        return if(self.esPrestigioUniversal()) unValor * 0.15 else 0
    }
}

class Entrenador{
    const cantidadCiclos    
    var nivelPrecision// 0 a 100
    var rol
    var estaEnSintonia = false 
    method nivelPrecision(){
        return nivelPrecision
    }

    method cambiarRol(nuevoRol) {
        if(!foz.roles().contains(nuevoRol)) {
            self.error("rol no valido")
        }
        rol = nuevoRol
    }
    method estaEnSintonia(){
        return estaEnSintonia
    }
    method cambiarSintonia() {
      estaEnSintonia = true
    }

    method esEliteGalactica(){
        return cantidadCiclos > 10 && rol.condicionRol(self)
    }
}

class Tecnologia {
    const nombre
    const valorEnergetico
    var activa= true
    method activa() {
      return activa
    }


    method valorEnergetico() {
        return valorEnergetico
    }
}