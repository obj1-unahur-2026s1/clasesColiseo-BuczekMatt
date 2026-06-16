import gladiador.*

class Arma{
   method valorDeAtaque() 

}

class ArmasDeFilo inherits Arma{
    var filo //entre 0 y 1
    var longitud // cm

    override method valorDeAtaque() {
      return filo*longitud
    }
    
}
class ArmasContundentes inherits Arma{
    var peso
    override method valorDeAtaque() {
      return peso
    }
}
object casco {
  method puntosDeArmaduraPara(unGladiador) = 10
}
object escudo {
  method puntosDeArmaduraPara(unGladiador) {
    return 5 + unGladiador.destreza()*0.1
  }
}





class Martillo inherits ArmasContundentes{
    
}
class Maza inherits ArmasContundentes{
    
}