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

    get '/todos' do 
        @todos = db.execute('SELECT todos.*, kategorier.namn AS kategori_namn FROM todos INNER JOIN kategorier ON kategori_id = kategorier.id ORDER BY kategori_id ')   
        ap @todos    
        erb(:'todos/index')
    end

    get '/kategorier' do
        @kategorier = db.execute('SELECT * FROM kategorier')
        ap @kategorier
        erb(:'kategorier/index')
    end


    get '/todos/new' do
      @kategorier = db.execute('SELECT * FROM kategorier')
      ap @todos
      erb(:"todos/new")
    end

    post '/todos/:id/delete' do |id|
        db.execute("DELETE FROM todos WHERE id =?" , id)
        redirect("/todos")
    end

    post '/todos/:id/status_complete' do |id|
        db.execute("UPDATE todos SET status=1 WHERE id =?" , id)
        redirect("/todos")
    end

    post '/todos/:id/status_incomplete' do |id|
        db.execute("UPDATE todos SET status=0 WHERE id =?" , id)
        redirect("/todos")
    end

    post '/todos' do
        ap params
        name = params["namn"]
        description = params["beskrivning"]
        status = params["satus"]
        category = params["kategori_id"]
        db.execute("INSERT INTO todos (namn, beskrivning, status, kategori_id) VALUES(?,?,?,?)", [name, description, status, category] )
        redirect("/todos")
    end

    

end


