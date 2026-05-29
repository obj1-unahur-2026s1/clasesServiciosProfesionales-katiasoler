class ProfesionalVinculado {
  var property universidad 
  method puedenTrabajarEn(){
    return [universidad.provincia()]
  } 
  method honorarios(){
    return universidad.honorariosRecomendados()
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
}
class ProfesionalLibre {
  var property universidad
  var property honorarios   
  const property puedeTrabajarEn = []  
}


class Universidad {
  var property provincia
  var property honorariosRecomendados
}