class Territorio{
    const seres = []
    var lembas = 10
    var tabaco = 10
    method lembas () = lembas
    method tabaco () = tabaco
    method seres() = seres
    method agregarSere(unSer){
        seres.add(unSer)
    }

    method seresTorpes(){
        return seres.filter({ s => s.habilidad() <= 1000})
    }
    method seresInmortales(){
        return seres.filter({s=>s.esInmortal()})
    }
    method valorMaximoDeHabilidad(){
        return self.seresInmortales().max({s => s.habilidad()}).habilidad()
    }
    method promedioTotalDeHabilidad(){
        return seres.sum({ s=> s.habilidad()}) / seres.size()
    }
    method esTerritorioSabio(){
        return seres.all({s =>s.habilidad() > 300})
    }
    method realizarTorneo(){
        seres.forEach({s => s.adquirirExp(8)})
    }
    method epifania() {
       self.seresTorpes().forEach({s => s.adquirirExp(8)})
    }
    method haySeresMortales(){
        return seres.any({s=> s.esInmortal()})
    }
    method capitan(){
        return seres.filter({s=> s.habilidad().between(1000, 3000)}).max( {s=> s.habilidad()})
    }
    method estaEnPaz(){
        return seres.all({s=>s.estaFelizConTerritoria(self)})
    }
    method somnolencia(){
        seres.forEach({s=>s.suenioProfundo()})
    }
    method consumoDeRecursos(){
        seres.forEach({s=> s.consumirRecurso(self)})
    }
}