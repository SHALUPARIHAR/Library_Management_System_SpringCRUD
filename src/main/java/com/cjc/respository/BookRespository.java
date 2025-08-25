package com.cjc.respository;

import java.util.List;

import com.cjc.model.Book;

public interface BookRespository {

	public void addBook(Book book);
	List<Book> getAllBook();
	public void saveBook(Book book);
	public Book getBookbyId(int id);
	public Book updateBook(Book book);
    public void deleteBook(int id);
}
