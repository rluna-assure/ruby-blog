# Datos iniciales — idempotentes (find_or_create_by!). Ver docs/13-seeds.md.
# Las contraseñas se toman de variables de entorno (.env), nunca en claro.

puts "Sembrando usuarios…"

users = {
  admin:  { name: "Administrador", email: "admin@blog.test",  password: ENV.fetch("ADMIN_PASSWORD", "admin123456") },
  author: { name: "Autor",         email: "author@blog.test", password: ENV.fetch("AUTHOR_PASSWORD", "author123456") },
  user:   { name: "Lector",        email: "user@blog.test",   password: ENV.fetch("USER_PASSWORD", "user123456") }
}

records = {}
users.each do |role, attrs|
  records[role] = User.find_or_create_by!(email: attrs[:email]) do |u|
    u.name     = attrs[:name]
    u.role     = role
    u.password = attrs[:password]
    u.active   = true
  end
end

puts "  → #{User.count} usuarios"

# --- Datos de ejemplo solo en desarrollo ---
if Rails.env.development?
  puts "Sembrando contenido de ejemplo (development)…"

  categories = ["Rails", "Hotwire", "General"].map do |name|
    Category.find_or_create_by!(name: name)
  end

  tags = ["tutorial", "noticias", "tips"].map do |name|
    Tag.find_or_create_by!(name: name)
  end

  author = records[:author]

  12.times do |i|
    title = "Artículo de ejemplo ##{i + 1}"
    post = Post.find_or_create_by!(slug: title.parameterize) do |p|
      p.title        = title
      p.user         = author
      p.category     = categories.sample
      p.body         = "Este es el contenido del #{title.downcase}. " * 8
      p.status       = :published
      p.published_at = Time.current - i.hours
    end
    post.tags = tags.sample(2) if post.tags.empty?
  end

  puts "  → #{Category.count} categorías, #{Tag.count} etiquetas, #{Post.count} artículos"
end

puts "Seeds completados."
