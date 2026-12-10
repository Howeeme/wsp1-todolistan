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
        @todos = db.execute(
            'SELECT todos.*, kategorier.namn AS kategori_namn 
            FROM todos 
            INNER JOIN kategorier 
            ON kategori_id = kategorier.id ORDER BY kategori_id ')   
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

    get '/todos/:id/edit' do |id|
        @todos = db.execute("SELECT * FROM todos WHERE id =?" ,id).first
        @kategorier = db.execute('SELECT * FROM kategorier')
        ap @kategorier
        ap @todos
        erb(:"todos/edit")
    end

    get '/kategorier/:id' do |id|
        @todos = db.execute("SELECT * FROM todos WHERE kategori_id =?", id)
        @kategorier = db.execute("SELECT * FROM kategorier WHERE id=?", id).first
        ap @kategorier
        ap @todos
        erb(:'kategorier/show')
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
        db.execute("INSERT INTO todos (namn, beskrivning, status, kategori_id) VALUES(?,?,?,?)", [name, description, 1, category] )
        redirect("/todos")
    end

    post '/todos/:id/update' do |id|
        ap params
        name = params["namn"]
        description = params["beskrivning"]
        category = params["kategori_id"]
        db.execute("UPDATE todos SET namn =?, beskrivning =?, kategori_id =? WHERE id =?", [name, description, category, id])
        redirect("/todos")
    end

end


