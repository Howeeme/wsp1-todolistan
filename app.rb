require 'debug'
require "awesome_print"

class App < Sinatra::Base
    register Sinatra::Reloader

    def db
      return @db if @db

      @db = SQLite3::Database.new(DB_PATH)
      @db.results_as_hash = true

      return @db
    end

    get '/todo' do        
        erb(:'todos/index')
    end

    post '/todo' do
        ap params
        name = params["namn"]
        description = params["beskrivning"]
        status = params["satus"]
        category = params["kategori_id"]
        db.execute("")


end

    post '/fruits' do
      ap params
      f_name = params["fruit_name"]
      f_tastiness = params["fruit_tastiness"]
      f_description = params["fruit_description"]
      f_category = params["category_id"]
      db.execute("INSERT INTO products (name, tastiness, description, category_id) VALUES(?,?,?,?)",  [f_name, f_tastiness, f_description, f_category] )
      redirect("/fruits")
