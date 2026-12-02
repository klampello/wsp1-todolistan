require 'debug'
require 'awesome_print'

class App < Sinatra::Base
  register Sinatra::Reloader

  def db
    return @db if @db

    @db = SQLite3::Database.new(DB_PATH)
    @db.results_as_hash = true
    @db.execute('PRAGMA foreign_keys = ON')
    return @db
  end

  get '/' do
    redirect '/todos'
  end

  get '/todos' do
    @todos = db.execute('SELECT todos.*, categories.name AS category_name
                        FROM todos
                        INNER JOIN categories ON todos.cat_id = categories.id
                        ORDER BY todos.id')

    ap @todos
    erb(:'todos/index')
  end

  get '/todos/:id' do |id|
    @todo = db.execute('SELECT todos.*, categories.name AS category_name
                       FROM todos
                       INNER JOIN categories ON todos.cat_id = categories.id
                       WHERE todos.id = ?', [id]).first

    halt 404, 'Uppgiften finns inte.' unless @todo

    ap @todo
    erb(:'todos/show')
  end
end