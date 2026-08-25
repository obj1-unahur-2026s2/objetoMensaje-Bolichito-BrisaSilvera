import cosas.*

object rosa {
  method leGusta(cosas) {
    return cosas.peso() <= 2000
  }
}

object estefania {
  method leGusta(cosas) {
    return cosas.esDeColorFuerte()
  }
}

object luisa {
  method leGusta(cosas) {
    return cosas.esDeMaterialQueBrilla()
  }
}

object juan {
  method leGusta(cosas) {
    return !cosas.esDeColorFuerte() || 
            (cosas.peso() >= 1200 && cosas.peso() <=1800)
  }
}