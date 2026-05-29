class ProfesionalVinculado {
  var property universidad 
  method puedenTrabajarEn(){
    return [universidad.provincia()]
  } 
  method honorarios(){
    return universidad.honorariosRecomendados()
  }
  //etapa 3
  method cobrarImporte(unImporte){
    universidad.recibirDonaciones(unImporte / 2)
  }
}
class ProfesionalAsociadoAlLitoral{
  var property universidad  
  method puedenTrabajarEn(){
    return ["Entre Rios", "Santa Fe", "Corrientes"]
  }
  method honorarios(){
    return 3000
  }
  //etapa 3
  method cobrarImporte(unImporte){
   asociacionDeProfDelLitoral.recibirDonacion(unImporte) 
  }
}
object asociacionDeProfDelLitoral {
  var totalRecaudado = 0
  method recibirDonacion(unImporte){
    totalRecaudado += unImporte
  }
}
class ProfesionalLibre {
  var property universidad
  var property honorarios  
  var importeTotal = 0 
  const property puedeTrabajarEn = []  
  //etapa 3
  method cobrarImporte(unImporte){
    importeTotal += unImporte
  }
  method pasarDinero(unProfesional, unaCantidad){
    if (importeTotal >= unaCantidad){
            unProfesional.cobrarDinero(unaCantidad)
            importeTotal -= unaCantidad
        }
        else{
            self.error("El dinero recaudado no es suficiente para transferir")
        }
    }
  
}


class Universidad {
  var property provincia
  var property honorariosRecomendados
  var donaciones = 0
  method totalDonaciones(){
    return donaciones
  }
  method recibirDonaciones(unImporte){
    donaciones += unImporte
  }
}