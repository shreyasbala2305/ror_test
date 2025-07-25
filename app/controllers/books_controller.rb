class BooksController < ApplicationController
    def index
        @books = Book.includes(:authors).all
    #     bookss = Book.includes(:authors).all
    #     render json: bookss.map{ |book| 
    #     {
    #         id: book.id,
    #         title: book.book_title,
    #         authors: book.authors.map { |a| { id: a.id, name: "#{a.first_name} #{a.last_name}" } }
    #     }
    # }
    end

    def new
        @book = Book.new
        @available_authors = Author.all
    end

    def create
        book = Book.new(book_params)
        if book.save
            book.author_ids = params[:book][:author_ids]
            redirect_to books_path, notice: 'Books created sucessfully.'
        else
            render :new
        end
    end

    def edit
        @book = Book.find(params[:id])
        @available_authors = Author.all
    end

    def update
        book = Book.find(params[:id])
        if book.update(book_params)
            book.author_ids = params[:book][:author_ids]
            redirect_to books_path, notice: 'Book updated sucessfully.'
        else
            render :edit
        end
    end

    def destroy
        @book = Book.find(params[:id])
        book.destroy
        redirect_to books_path, notice: 'Book deleted.'
    end

    def show
        book = Book.includes(:authors).find(params[:id])
        render json: {
            id: book.id,
            title: book.book_title,
            authors: book.authors.map { |a| { id: a.id, name: "#{a.first_name} #{a.last_name}" } }
        }
    end


    private

    def book_params
        params.require(:book).permit(:book_title, author_ids: [])
    end

end