# db/seeds.rb
#
# ⚠️ `db:prepare` (lancé par bin/docker-entrypoint) exécute ce fichier quand
# il initialise une base vide. Aucun identifiant ne doit donc y figurer en
# dur : le dépôt est public.
#
# Création du premier administrateur :
#   ADMIN_EMAIL=moi@exemple.com ADMIN_USERNAME=papa ADMIN_PASSWORD='...' bin/rails db:seed
#
# Sans ces variables, le seed ne crée rien.

email    = ENV["ADMIN_EMAIL"]
username = ENV["ADMIN_USERNAME"]
password = ENV["ADMIN_PASSWORD"]

if email.present? && username.present? && password.present?
  User.find_or_create_by!(email: email) do |u|
    u.username = username
    u.password = password
    u.admin    = true
  end
  puts "Administrateur #{email} prêt."
else
  puts "Seed ignoré : ADMIN_EMAIL, ADMIN_USERNAME et ADMIN_PASSWORD non définis."
end
