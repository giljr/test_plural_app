### 🧪 Testing Custom Portuguese Inflections in Rails

This guide walks you through creating a minimal Rails API app and configuring **custom pluralization and singularization rules** for Portuguese terms used in fiscal and administrative contexts.

```text
TESTED: 
rails -v # Rails 8.0.4

ruby -v  # ruby 3.4.2 (2025-02-15 revision d2930f8e7a) +PRISM [x86_64-linux]
```
---

#### 1. Create a new Rails API application

```ruby
rails new inflect_app --api
cd inflect_app
code .
bundle install
```

#### 2. Configure the Inflector Rules

Open the file:
```ruby
config/initializers/inflections.rb
```
Replace its content with:
```ruby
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
```
#### 3. Generate Test Models

Run these commands to create models that trigger your inflection rules:

```ruby
rails g model infracao descricao:string
rails g model fiscal nome:string
rails g model papel tipo:string
rails g model farol_contabil status:string
rails g model consul pais:string
rails g model contribuinte nome:string
rails g model auditor nivel:string
rails g model analise resultado:string
rails g model painel_fiscal ativo:boolean
rails g model valor total:decimal
rails g model painel view:string
rails g model usuario_comum nome:string
rails g model observer_farol log:string
rails g model processo_analise content:string
rails g model combustivel cota:string
rails g model cod_orgao lotacao:string
rails g model cidadao nome:string
rails g model gestor nome:string
rails g model arrecadação_parcial quantum:decimal
rails g model nota_legal premio:decimal
rails g model minicipio_cota percentual:decimal
```

This will generate model files under `app/models` using the custom pluralization logic you defined.

#### 4. Verify the Inflections

As you know, in Rails conventions, the `model` name is `singular`, and the corresponding `database` table name is `plural`.

To verify the plural forms generated, check the file names inside the `db/migrate` folder — the table names there reflect how Rails applied your custom pluralization rules.

To confirm that the rules are working, run the Rails console:
```bash
rails console
```
Then test a few examples interactively:
```ruby
"fiscal".pluralize     # => "fiscais"
"analise".pluralize    # => "analises"
"contabil".pluralize   # => "contabeis"
"consul".pluralize     # => "consules"
"orgao".pluralize      # => "orgaos"
"auditor".pluralize    # => "auditores"
"infraçao".pluralize   # => "infrações"
```

And check the reverse:
```ruby
"fiscais".singularize  # => "fiscal"
"analises".singularize # => "analise"
"consules".singularize # => "consul"
"orgaos".singularize   # => "orgao"
```

#### 5. Delete Test Models (Optional)

If you just created the models for testing and want to clean up your app:
```ruby
rails d model infracao descricao:string
rails d model fiscal nome:string
rails d model papel tipo:string
rails d model farol_contabil status:string
rails d model consul pais:string
rails d model contribuinte nome:string
rails d model auditor nivel:string
rails d model ultima_analise resultado:string
rails d model painel_fiscal ativo:boolean
rails d model valor total:decimal
rails d model painel view:string
rails d model usuario_comum nome:string
rails d model observer_farol log:string
rails d model processo_analise content:string
rails d model combustivel cota:string
rails d model cod_orgao lotacao:string
rails d model cidadao nome:string
rails d model gestor nome:string
rails d model arrecadação_parcial quantum:decimal
rails d model nota_legal premio:decimal
rails d model parte_quota percentual:decimal
rails d model minicipio_cota percentual:decimal
```


**👉️ Reserved Words**: 

Consider the following output:
```ruby
rails g model analise content:string
      invoke  active_record
The name 'Analise' is either already used in your application or reserved by Ruby on Rails. Please choose an alternative or use --skip-collision-check or --force to skip this check and run this generator again.
```
In situations like this, it’s best **not** to rely on inflection rules such as:

~~inflect.irregular 'analise', 'analises'~~

Some words cause conflicts because **Rails treats them as reserved** or already **mapped internally**.

A **better approach** is to use **compound names**, for example:
```ruby
rails g model ultima_analise resultado:string
```
Using composed words *avoids naming collision*s and keeps your models *semantically clear*.

Here are the **Ruby reserved words, Rails Internals namespaces, ActiveRecord names** keywords:
```
| ENCODING     | elsif    | redo     | while       |
| LINE         | end      | rescue   | yield       |
| FILE         | ensure   | retry    | application |
| BEGIN        | false    | return   | controller  |
| END          | for      | self     | mail        |
| alias        | if       | super    | models      |
| and          | in       | then     | resource    |
| begin        | module   | true     | assets      |
| break        | next     | undef    | test        |
| case         | nil      | unless   | defined?    |
| class        | yes      | until    | do          |
| def          | or       | when     | else        |
| applications | model    | mailers  | controllers |
| resources    | app      | tests    | not         |
| index        | type     | id       | analise     |
```

#### ✅ Done

You now have a Rails API configured with custom inflection rules for Portuguese (pt-BR) nouns — especially useful for applications in fiscal, administrative, or legal domains.

#### 💡 Tip: You can extend these rules for verbs or adjectives by adding more regex patterns to inflections.rb.
