# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

WikiPost.destroy_all

WikiPost.create!([
  { title: 'Introducción a Ruby', content: 'Ruby es un lenguaje de programación dinámico y de código abierto enfocado en la simplicidad y productividad.', author: 'Yukihiro Matsumoto' },
  { title: '¿Qué es Rails?', content: 'Ruby on Rails, o simplemente Rails, es un framework de aplicaciones web del lado del servidor escrito en Ruby.', author: 'David Heinemeier Hansson' },
  { title: 'Active Record', content: 'Active Record es el M de MVC - el modelo - que es la capa del sistema responsable de representar los datos de negocio y la lógica.', author: 'Martin Fowler' }
])

10000.times do
  WikiPost.create!({ title: SecureRandom.hex(5), content: 'test content', author: 'santi' })
end

puts "Se han creado #{WikiPost.count} wiki posts."
