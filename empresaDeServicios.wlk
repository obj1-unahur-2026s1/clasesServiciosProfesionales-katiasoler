import solicitantes.*
class Empresa {
   const profesionales = []
   const clientes = []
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
   //etapa 2
   method puedeSatisfacer(unSolicitante){
     return profesionales.any({p => unSolicitante.puedeSerAtendida(p)})
   }
   //etapa 4
   method darServicio(unSolicitante){
     if (self.puedeSatisfacer(unSolicitante)){
          const profesionalAleatorio = self.profesionalesQuePuedenAtender(unSolicitante).anyOne()
          profesionalAleatorio.cobrarImporte(profesionalAleatorio.honorarios())
          clientes.add(unSolicitante)
     }
     else{
          self.error("No se le puede dar servicio a este solicitante")
     }
   }
   method profesionalesQuePuedenAtender(unSolicitante){
     return profesionales.filter({p => unSolicitante.puedeSerAtendida(p)})
   }
   method cantidadDeClientes(){
     return clientes.size()
   }
   method tieneElCliente(unSolicitante){
     return clientes.contains(unSolicitante)
   }
   //desafio final
   method esPocoAtractivo(unProfesional){
     return 
     unProfesional.puedenTrabajarEn().any({prov => self.algunProfesionalPuedeTrabajarEn(prov)
                                             and unProfesional.honorarios() >
                                              self.profesionalMasBaratoQuePuedeTrabajarEn(prov)})
      
   }

   method algunProfesionalPuedeTrabajarEn(unaProvincia){
     return profesionales.contains{p => p.puedeTrabajarEn().contains(unaProvincia)}
   }
   method profesionalesQuePuedenTrabajarEn(unaProvincia){
     return profesionales.filter{p => p.puedeTrabajarEn().contains(unaProvincia)}
   }
   method profesionalMasBaratoQuePuedeTrabajarEn(unaProvincia){
     return self.profesionalesQuePuedenTrabajarEn(unaProvincia).min({p => p.honorarios()})
   }
}   