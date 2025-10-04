# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# db/seeds.rb
Recipe.destroy_all

recipes_data = [
  {
    title: "Pasta al Pesto",
    cook_time: 20,
    difficulty: "Easy",
    instructions_html: <<~HTML
      <h3>Ingredientes</h3>
      <ul>
        <li>200 g de pasta</li>
        <li>2 cdas de pesto</li>
        <li>Sal, pimienta y aceite de oliva</li>
      </ul>
      <h3>Pasos</h3>
      <ol>
        <li>Hervir la pasta hasta al dente.</li>
        <li>Mezclar con el pesto y un chorrito de aceite.</li>
        <li>Ajustar sal y pimienta.</li>
      </ol>
    HTML
  },

  {
    title: "Arroz con Verduras",
    cook_time: 30,
    difficulty: "Medium",
    instructions_html: <<~HTML
      <h3>Ingredientes</h3>
      <ul>
        <li>1 taza de arroz</li>
        <li>2 tazas de caldo</li>
        <li>Zanahoria, pimiento, arvejas</li>
        <li>Cebolla y ajo</li>
      </ul>
      <h3>Pasos</h3>
      <ol>
        <li>Sofreír cebolla y ajo, agregar verduras.</li>
        <li>Agregar arroz, nacarar 1 min y sumar el caldo.</li>
        <li>Cocinar a fuego bajo hasta absorber, reposar 5 min.</li>
      </ol>
    HTML
  },

  {
    title: "Lasaña Clásica",
    cook_time: 90,
    difficulty: "Hard",
    instructions_html: <<~HTML
      <h3>Ingredientes</h3>
      <ul>
        <li>Láminas de lasaña</li>
        <li>Salsa boloñesa</li>
        <li>Salsa bechamel</li>
        <li>Queso mozzarella</li>
      </ul>
      <h3>Pasos</h3>
      <ol>
        <li>Armar capas: salsa, láminas, boloñesa, bechamel y queso.</li>
        <li>Repetir y terminar con queso.</li>
        <li>Hornear 40–45 min a 180&nbsp;°C, gratinar al final.</li>
      </ol>
    HTML
  }
]

recipes_data.each do |r|
  recipe = Recipe.create!(title: r[:title], cook_time: r[:cook_time], difficulty: r[:difficulty])
  recipe.instructions = r[:instructions_html] # ActionText
  recipe.save!
end

puts "Seeded #{Recipe.count} recipes"
