sudo -i
git clone https://github.com/danieljaouen/word-quiz.git /srv/word-quiz
cd /srv/word-quiz
export MIX_ENV=prod
mix deps.get --only prod
mix compile
mix assets.deploy
# export DATABASE_URL=ecto://myapp:SECRET@localhost/myapp_prod
# mix ecto.create
# mix ecto.migrate
mix phx.gen.secret | tail -1        # copy this: SECRET_KEY_BASE
