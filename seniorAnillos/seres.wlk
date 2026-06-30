class Seres{
    var habilidad
    var exp
    method exp()= exp
    method habilidad ()
    method esInmortal()
    method adquirirExp(unValor)
    method suenioProfundo()
    method estaFelizConTerritoria(unTerritorio)
    method consumirRecurso(unTerritorio)
}
class Elfo inherits Seres{
    var canciones = 20
    method canciones() = canciones

    method incremertanCanciones(unValor){
        canciones = canciones + unValor
    }

    method disminuirCanciones (unValor){
        canciones = (canciones - unValor).max(0)
    }
    override method esInmortal(){
        return true
    }
    override method habilidad (){
        return if (canciones <= 60) 180 else canciones * 3
    }
    override method adquirirExp(unValor){
        canciones = canciones * 2
        exp += unValor
    }
    override method suenioProfundo(){
        canciones = (canciones - 10).max(0) 
    }
    override method estaFelizConTerritoria(unTerritorio){
        return unTerritorio.lembas() >= 8
    }
    override method consumirRecurso(unTerritorio){
        unTerritorio.lembas() - 3
        canciones += 15
    }
}

class Hobbit inherits Seres{
    var amigos = 40
    var canciones = 6
    method canciones() = canciones
    method amigos() = amigos
    override method habilidad(){
        return if (amigos < 60) canciones * 100 else canciones * 50
    }
    method organizarFiesta(){
        amigos += 5
        canciones += 5
    }
    override method esInmortal(){
        return self.estaFeliz()
        
    }
    method estaFeliz(){
        return amigos > 20
    }
    override method adquirirExp(unValor){
        amigos += 8
    }
    override method suenioProfundo(){
        amigos = (amigos-3).max(0)
    }
    override method estaFelizConTerritoria(unTerritorio){
        return unTerritorio.seres().count({s=> s.habilidad() > self.habilidad() }) <= 2
    }
    override method consumirRecurso(unTerritorio){
        unTerritorio.tabaco() - 4
        amigos += 7
        canciones += 7 
    }
}
class Enano inherits Seres{
    var ira = 200
    method ira () = ira
    override method habilidad(){
        return ira * 2
    }
    override method esInmortal(){return false}
    override method adquirirExp(unValor){
        exp +=unValor
        ira += 300
    }
    override method suenioProfundo(){
        ira = (ira - 50).max(0)
    }
    override method estaFelizConTerritoria(unTerritorio){
        return unTerritorio.seresTorpes().size() >= 1
    }
    override method consumirRecurso(unTerritorio){}

    method equilibrarse(unValor){
        if (self.habilidad() <= 700){
            self.adquirirExp(unValor)
        }else self.suenioProfundo()
    }
}

class ElfoSilvano inherits Elfo {
    override method habilidad(){
        return super () + 400
    }
}

class EnanoHerrero inherits Enano{
    var espadasFabricadas = 3
    override method habilidad(){
        return super() + espadasFabricadas * 100
    }
    override method adquirirExp(unValor){
        super (unValor)
        espadasFabricadas += 1
    }

}

class EnanoFurioso inherits Enano{
    var habilidadFuriosa = 2000

    method variarHabilidadFuriosa(unValor){
        habilidadFuriosa = (habilidadFuriosa + unValor)
    }    
    override method habilidad(){
        return (super() + habilidadFuriosa ).min(2000)
    }
}
class EnanoMinero inherits Enano{
    var escondites = 0
    var candados = 5
    var oroEscondido = 3
    method escondites() = escondites

     override method adquirirExp(unValor){     
        super(unValor)
        escondites += 1
         
     }

     override method suenioProfundo(){
        super()
        if (escondites >= 2){candados +=1}
     }
     method valorEscondite(){
        return (candados * oroEscondido) + 20
     }

}



