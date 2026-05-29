class Persona {
    var property provincia 
    method puedeSerAtendida(unProfesional){
        return unProfesional.puedeTrabajarEn().contains(provincia)
    } 
}

class Institucion{
    const universidades = []
    method puedeSerAtendida(unProfesional){
        return universidades.contains(unProfesional.universidad()) 
    }
}

class Club{
    const provincias = []
    method puedeSerAtendida(unProfesional){
        return unProfesional.puedeTrabajarEn().any({prov => provincias.contains(prov)})
    }
}