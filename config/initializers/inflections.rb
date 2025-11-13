# frozen_string_literal: true

# 🇧🇷 Regras de inflexões em português (pt-BR) - sem acentuação crítica
ActiveSupport::Inflector.inflections(:en) do |inflect|
  # --- PLURALIZAÇÃO ---
  inflect.plural(/ao$/i,  "oes")  # infração → infrações, autorização → autorizações, órgão → órgãos
  inflect.plural(/al$/i,  "ais")  # fiscal → fiscais, municipal → municipais
  inflect.plural(/el$/i,  "eis")  # papel → papeis de adminstração, cordel → cordéis
  inflect.plural(/ol$/i,  "ois")  # farol contábil → faróis contábeis
  inflect.plural(/m$/i,   "ns")   # armazém → armazéns, contribuinte comum → contribuintes comuns
  inflect.plural(/r$/i,   "res")  # auditor → auditores,trabalhador → trabalhadores, gestor → gestores, devedor → devedores, credor → credores
  inflect.plural(/se$/i,  "ses")  # análise → análises, base → bases, fase → fases
  inflect.plural(/l$/i,   "is")   # abril → abris, barril → barris, combustível → combustíveis

  # --- SINGULARIZAÇÃO ---
  inflect.singular(/oes$/i, "ao") # infrações → infração, autorizações → autorização, órgãos → órgão
  inflect.singular(/ais$/i, "al") # fiscais → fiscal, municipais → municipal
  inflect.singular(/eis$/i, "el") # papeis de administração → papel de administração, cordéis → cordel
  inflect.singular(/ois$/i, "ol") # faróis contábeis → farol contábil
  inflect.singular(/ns$/i,  "m")  # armazéns → armazém, contribuintes comuns → contribuinte comum
  inflect.singular(/res$/i, "r")  # auditores → auditor, trabalhadores → trabalhador, gestores → gestor, devedores → devedor, credores → credor
  inflect.singular(/ses$/i, "s")  # análises → análise, bases → base, fases → fase
  inflect.singular(/is$/i,  "l")  # combustíveis → combustível

  # --- IRREGULARES ---
  inflect.irregular "cidadao", "cidadaos"
  inflect.irregular "orgao", "orgaos"
  inflect.irregular "consul", "consules"
  inflect.irregular "contabil", "contabeis"
  inflect.irregular "analise", "analises"
end
