
object luke {
    var vehiculoActual = alambiqueVeloz
    var ultimoRecuerdo = ""
    method cambiarDeVehiculo(nuevoVehiculo){vehiculoActual = nuevoVehiculo}
    method viajar(ciudad){
        if(ciudad.puedeViajar(vehiculoActual)){
            ultimoRecuerdo = ciudad.recuerdo()
            vehiculoActual.sufrirConsecuencias()
        }
    }
}
/*..................VEHICULOS..................*/
object alambiqueVeloz{
    var combustible = 50
    var esVehiculoRapido = true
    method combustible() = combustible
    method esRapido() = esVehiculoRapido
    method recargarCombustible(litros){combustible = combustible + litros}
    method sufrirConsecuencias(){}
    method viajar(ciudad){combustible = combustible - 10}
}
object superChatarraEspecial{
    var tieneCaniones = false
    var combustible = 0
    const esVehiculoRapido = false
    method combustible(){
        if (!tieneCaniones) {
            return 80 } 
        else {return 50}
    }
    method esRapido() = esVehiculoRapido
    method cambioCaniones(){tieneCaniones = not tieneCaniones}
    method viajar(ciudad){
        self.cambioCaniones()
    }
}
object  antiguallaBlindada  {
    var cantidadGangster = 5
    var combustible = 50
    method combustible() = combustible
    method cambiarCantidadDeGangsters(nuevoValor) {cantidadGangster = nuevoValor.max(1)}
    method esRapido() = cantidadGangster < 7
    method viajar(ciudad){}
}


/*..................CIUDADES..................*/
object paris{
   const recuerdo =  "llavero torre eiffel"
   method recuerdo() = recuerdo
   method puedeViajar(vehiculo){
        return vehiculo.combustible() >= 10
   }
}
object buenosAires{
    var recuerdo = "mate con yerba"
    method recuerdo() = recuerdo
    method cambiarRecuerdo(){
        if (!presidente.esYerbero()){
            return "mate sin yerba"
        }
        else return "mate con yerba"
    }
    method puedeViajar(vehiculo){
        return vehiculo.esRapido()
   }
}
object presidente{
    var esYerbero = true
    method esYerbero() = esYerbero
}

object bagdad{
    var recuerdo =  "bidon de crudo"
    method recuerdo() = recuerdo
    method cambiarRecuerdo(){
        return "bomba atomica"
    }
    method puedeViajar(vehiculo){}
        
}
object lasVegas{
    var ciudadHomenajeada = paris
    method cambiarCiudadHomenajeada(nuevaCiudad) {ciudadHomenajeada = nuevaCiudad}
    method recuerdo() = ciudadHomenajeada.recuerdo()
    method puedeViajar(vehiculo) = ciudadHomenajeada.puedeViajar(vehiculo)
}