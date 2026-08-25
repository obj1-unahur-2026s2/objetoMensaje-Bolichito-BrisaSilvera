import wollok.mirror.*
object rojo {
  method esDeColorFuerte() {
    return true   
  }
}


object verde {
  method esDeColorFuerte() {
    return true   
  }
}

object naranja {
  method esDeColorFuerte() {
    return true   
  }
}

object celeste {
  method esDeColorFuerte() {
    return false  
  }
}

object parda {
  method esDeColorFuerte() {
    return false   
  }
}


object cobre {
  method esDeMaterialQueBrilla() {
    return true
  }
}

object vidrio {
  method esDeMaterialQueBrilla() {
    return true
  }
}

object lino {
  method esDeMaterialQueBrilla() {
    return false
  }
}

object madera {
  method esDeMaterialQueBrilla() {
    return false
  }
}

object cuero {
  method esDeMaterialQueBrilla() {
    return false
  }
}


object remera {
  method peso() {
    return 800
  }
  method color() {
    return rojo
  }
  method material() {
    return lino 
  }
  method esDeColorFuerte() {
    return self.color().esDeColorFuerte()
  }
  method esDeMaterialQueBrilla() {
    return self.material().esDeMaterialQueBrilla()
  }
}



/* 
           - - - - - - - - - otra opcion de escribir lo mismo - - - - - - - - -

method peso() = 800
method color() = rojo
method material() = lino
method esDeColorFuerte() = self.color().esDeColorFuerte()
method esDeMaterialQueBrilla() = self.material().esDeMaterialQueBrilla()
*/


object pelota {
  method peso() = 1300
  method color() = parda
  method material() = cuero
  method esDeColorFuerte() = self.color().esDeColorFuerte()
  method esDeMaterialQueBrilla() = self.material().esDeMaterialQueBrilla()
}

object bibloteca {
  method peso() = 8000
  method color() = verde
  method material() = madera
  method esDeColorFuerte() = self.color().esDeColorFuerte()
  method esDeMaterialQueBrilla() = self.material().esDeMaterialQueBrilla()
}

object munieco {
  var peso= 0
  //consulta el peso
  method peso() {
    return peso
  }
  //cambio el peso por el que le paso --> seria muñeco.peso() y muñeco.peso(100)
 method cambiarPeso(nuevoPeso) {
  peso= nuevoPeso
 }
  method color() = celeste
  method material() = vidrio
  method esDeColorFuerte() = self.color().esDeColorFuerte()
  method esDeMaterialQueBrilla() = self.material().esDeMaterialQueBrilla()
}


object placa {
  var peso= 0
  var color= naranja 
  method peso() {
    return peso
  }
 method cambiarPeso(nuevoPeso) {
  peso= nuevoPeso
 }
 method color() {
  return color
 }
  method cambiarColor(nuevocolor) {
    color= nuevocolor
  }
  method material() = vidrio
  method esDeColorFuerte() = self.color().esDeColorFuerte()
  method esDeMaterialQueBrilla() = self.material().esDeMaterialQueBrilla()
}

object arito {
  method peso() = 180
  method color() = celeste
  method material() = cobre
  method esDeColorFuerte() = self.color().esDeColorFuerte()
  method esDeMaterialQueBrilla() = self.material().esDeMaterialQueBrilla()
}


object banquito {
  var color= naranja 

 method peso() = 1700

 method color() {
  return color
 }

  method cambiarColor(nuevocolor) {
    color= nuevocolor
  }

  method material() = madera
  method esDeColorFuerte() = self.color().esDeColorFuerte()
  method esDeMaterialQueBrilla() = self.material().esDeMaterialQueBrilla()
}


//guardarAdentro

object cajita {
  var objetoAdentro = remera

  method objetoAdentro() {
    return objetoAdentro 
  }

  method objetoAdentro(nuevoObjeto) {
    objetoAdentro = nuevoObjeto
  }

  method peso() {
    return 400 + objetoAdentro.peso()
  }

  method color() = rojo
  method material() = cobre
  method esDeColorFuerte() = self.color().esDeColorFuerte()
  method esDeMaterialQueBrilla() = self.material().esDeMaterialQueBrilla()
}