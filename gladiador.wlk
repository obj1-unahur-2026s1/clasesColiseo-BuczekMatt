import armas.*

class Gladiador {
    var vida = 100
    method vida() = vida
    method fuerza()
    method destreza()
    method atacarA(unGladiador){
        unGladiador.recibirDaño(self.poderDeAtaque() - unGladiador.defenza())
    }
    method recibirDaño(unDaño) {
        vida -= unDaño
    }
    method defenza()
    method poderDeAtaque()
    method pelearCon(unGladiador) {
        self.atacarA(unGladiador)
        unGladiador.atacarA(self)
    }
    method puedeCombatir() = vida > 0
}

class Mirmillones inherits Gladiador{
    var fuerza
    var arma
    var armadura

    override method destreza() = 15
    override method fuerza() = fuerza
    method cambiarArmadura(nuevaArmadura) {
      armadura=nuevaArmadura
    }
    override method poderDeAtaque() {
      return arma.valorDeAtaque() + self.fuerza()
    }
    override method defenza() {
      return armadura.puntosDeArmaduraPara(self) + self.destreza()
    }

}
class Dimachaerus inherits Gladiador{
    const armas = []
    var destreza 

    override method fuerza() = 10
    override method destreza() = destreza
    method agregarArma(unArma) {
      armas.add(unArma) 
    }
    override method poderDeAtaque() {
      return self.fuerza() + armas.sum({a =>a.valorDeAtaque()}) 
    }
    override method atacarA(unGladiador){
        super(unGladiador)
        destreza += 1
    }
    override method defenza() {
      return self.destreza()/2
    }
    
}