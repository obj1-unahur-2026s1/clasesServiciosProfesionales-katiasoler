class Empresa {
   const profesionales = []
   var property honorarioReferencia
   method contratar(unProfesional){
        profesionales.add(unProfesional)
   }
   method despedir(unProfesional){
        profesionales.remove(unProfesional)
   }
   method cantidadProfesionalesQueEstudiaronEn(unaUniversidad){
    return profesionales.count({p => p.universidad() == unaUniversidad})
   }
   method profesionalesCaros(){
    return profesionales.filter({p => p.honorarios()> self.honorarioReferencia() })
   }
   method universidadesFormadoras(){
    return profesionales.map({p => p.universidad()}).asSet().asList()
   }
   //preguntar si esta bien el as set para q no se repitan
   method profesionalMasBarato(){
    return profesionales.min({p => p.honorarios()})
   }
   method esDeGenteAcotada(){
    return profesionales.puedenTrabajarEn().size() <= 3
   }
}