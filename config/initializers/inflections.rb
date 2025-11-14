# frozen_string_literal: true

# 🇧🇷 Regras de inflexões em português (pt-BR) - sem acentuação crítica
ActiveSupport::Inflector.inflections(:en) do |inflect|
  # --- PLURALIZAÇÃO ---
  inflect.plural(/ao$/i,  "oes")  # infração → infrações, autorização → autorizações
  inflect.plural(/al$/i,  "ais")  # fiscal → fiscais, municipal → municipais
  inflect.plural(/el$/i,  "eis")  # papel → papéis de adminstração, cordel tributário → cordéis tributários
  inflect.plural(/ol$/i,  "ois")  # farol contábil → faróis contábeis
  inflect.plural(/m$/i,   "ns")   # armazém → armazéns, contribuinte comum → contribuintes comuns
  inflect.plural(/r$/i,   "res")  # auditor → auditores, trabalhador → trabalhadores, gestor → gestores, devedor → devedores, credor → credores
  inflect.plural(/se$/i,  "ses")  # análise → análises, base → bases, fase da tributação → fases das tributações
  inflect.plural(/l$/i,   "is")   # combustível → combustíveis, arrecadação parcial → arrecadações parciais, regime legal → regimes legais

  # --- SINGULARIZAÇÃO ---
  inflect.singular(/oes$/i, "ao") # infrações → infração, autorizações → autorização
  inflect.singular(/ais$/i, "al") # fiscais → fiscal, municipais → municipal
  inflect.singular(/eis$/i, "el") # papéis de administração → papel de administração, cordéis → cordel
  inflect.singular(/ois$/i, "ol") # faróis contábeis → farol contábil
  inflect.singular(/ns$/i,  "m")  # armazéns → armazém, contribuintes comuns → contribuinte
  inflect.singular(/res$/i, "r")  # auditores → auditor, trabalhadores → trabalhador, gestores → gestor, devedores → devedor, credores → credor
  inflect.singular(/ses$/i, "s")  # análises → análise, bases → base, fases → fase
  inflect.singular(/is$/i,  "l")  # combustíveis → combustível, arrecadações parciais → arrecadação parcial , regimes legais → regime legal

  # --- IRREGULARES ---
  inflect.irregular "cidadao", "cidadaos"   # proteção do cidadão → proteções do cidadãos
  inflect.irregular "orgao", "orgaos"       # orgão gestor → órgãos gestores
  inflect.irregular "consul", "consules"    # prerrogativa de consul → prerrogativas de consules
  inflect.irregular "contabil", "contabeis" # Auditoria contábil → auditorias contábeis
  inflect.irregular "analise", "analises"   # análise contábil → análises contábeis
  inflect.irregular "quota", "quotas"       # quota parte → quotas partes
  inflect.irregular "cota", "cotas"         # cota municipal → cotas municipais
end
