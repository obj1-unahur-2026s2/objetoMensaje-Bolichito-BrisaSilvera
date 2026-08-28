import cosas.*
import personas.*

object bolichito {
    method esBrillante() = vidriera.objetoEnVidriera().esDeMaterialQueBrilla() and mostrador.objetoEnMostrador().esDeMaterialQueBrilla()

    method esMonocromatico() = vidriera.objetoEnVidriera().color() == mostrador.objetoEnMostrador().color()

    method estaEquilibrado() = mostrador.objetoEnMostrador().peso() > vidriera.objetoEnVidriera().peso() 

    method tieneAlgoExhibidoDe(color) = vidriera.objetoEnVidriera().color() == color or mostrador.objetoEnMostrador().color() == color

    method puedeMejorar() = !self.estaEquilibrado() and !self.esMonocromatico()// ! -> es equivalente al not --> una solucion que plantee fue not (self.estaEquilibrado() and self.esMonocromatico()) pero al ponerlo en () y el not afuera hace que sea un or por dentro
    
    method puedeOfrecerleAlgoA(persona) = persona.leGusta(vidriera.objetoEnVidriera()) or persona.leGusta(mostrador.objetoEnMostrador())
}

object vidriera {
    var objetoEnVidriera = munieco

    method objetoEnVidriera() = objetoEnVidriera

    method ponerEnVidriera(nuevoProducto) {
      objetoEnVidriera = nuevoProducto
    }
  
}

object mostrador {
    var objetoEnMostrador = arito

    method objetoEnMostrador() = objetoEnMostrador

    method ponerEnMostrador(nuevoProducto) {
        objetoEnMostrador= nuevoProducto
    }
} 

//munieco peso ->100 -> color celeste

//arito peso -> 180 