class AuthorsController < ApplicationController
    def index
        @authors = Author.includes(:books).all
        authorss = Author.includes(:books).all
        render json: authorss.map { |author|
            {
            id: author.id,
            name: "#{author.first_name} #{author.last_name}",
            date_of_birth: author.date_of_birth,
            books: author.books.map { |b| { id: b.id, title: b.book_title } }
            }
        }
    end

    def new
        @author = Author.new
    end

    def create
        author = Author.new(author_params)
        if author.save
            redirect_to authors_path, notice: 'Author added sucessfully.'
        else
            render :new
        end
    end

    def edit
        @author = Author.find(params[:id])
    end

    def update
        author = Author.find(params[:id])
        if author.update(author_params)
            redirect_to authors_path, notice: 'Author updated sucessfully.'
        else
            render :edit
        end
    end

    def destroy
        @author = Author.find(params[:id])
        author.destroy
        redirect_to authors_path, notice: 'Author deleted.'
    end

    def show
        author = Author.includes(:books).find(params[:id])
        render json: {
            id: author.id,
            name: "#{author.first_name} #{author.last_name}",
            date_of_birth: "#{author.date_of_birth}",
            books: author.books.map { |b| {id: b.id, title: b.book_title}}
        }
    end

    private

    def author_params
        params.require(:author).permit(:first_name, :last_name, :date_of_birth)
    end
    
end
